.class public Landroid/health/HealthFitnessStatsLog;
.super Ljava/lang/Object;
.source "HealthFitnessStatsLog.java"


# static fields
.field public static final blacklist ANNOTATION_ID_DEFAULT_STATE:B = 0x6t

.field public static final blacklist ANNOTATION_ID_EXCLUSIVE_STATE:B = 0x4t

.field public static final blacklist ANNOTATION_ID_IS_UID:B = 0x1t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD:B = 0x3t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B = 0x5t

.field public static final blacklist ANNOTATION_ID_STATE_NESTED:B = 0x8t

.field public static final blacklist ANNOTATION_ID_TRIGGER_STATE_RESET:B = 0x7t

.field public static final blacklist ANNOTATION_ID_TRUNCATE_TIMESTAMP:B = 0x2t

.field public static final blacklist EXERCISE_ROUTE_API_CALLED:I = 0x28e

.field public static final blacklist EXERCISE_ROUTE_API_CALLED__OPERATION__OPERATION_READ:I = 0x0

.field public static final blacklist EXERCISE_ROUTE_API_CALLED__OPERATION__OPERATION_UPSERT:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_CALLED:I = 0x268

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__API_METHOD_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__CAN_CONNECT_MATCHING_APPS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__CREATE_CONNECT_MATCHING_APPS_INTENT:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__CREATE_MEDICAL_DATA_SOURCE:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__DELETE_DATA:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__DELETE_MEDICAL_DATA_SOURCE_WITH_DATA:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_IDS:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__GET_CHANGES:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__GET_CHANGES_TOKEN:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__GET_GRANTED_PERMISSIONS:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_IDS:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_REQUESTS:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__INSERT_DATA:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__READ_AGGREGATED_DATA:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__READ_DATA:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__READ_MEDICAL_RESOURCES_BY_IDS:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__READ_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__REVOKE_ALL_PERMISSIONS:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__UPDATE_DATA:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_METHOD__UPSERT_MEDICAL_RESOURCES:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_STATUS__ERROR:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_CALLED__API_STATUS__SUCCESS:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_CALLED__CALLER_FOREGROUND_STATE__BACKGROUND:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_CALLED__CALLER_FOREGROUND_STATE__FOREGROUND:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_CALLED__CALLER_FOREGROUND_STATE__UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__NOT_DEFINED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__NOT_USED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_15_MIN_ABOVE_3000:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_15_MIN_BW_1000_TO_2000:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_15_MIN_BW_2000_TO_3000:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_15_MIN_BW_500_TO_1000:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_15_MIN_UNDER_500:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_ABOVE_5000:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_BW_1000_TO_2000:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_BW_2000_TO_3000:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_BW_3000_TO_4000:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_BW_4000_TO_5000:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_BACKGROUND_24_HRS_UNDER_1000:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_15_MIN_ABOVE_4000:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_15_MIN_BW_1000_TO_2000:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_15_MIN_BW_2000_TO_3000:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_15_MIN_BW_3000_TO_4000:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_15_MIN_UNDER_1000:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_ABOVE_6000:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_BW_2000_TO_3000:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_BW_3000_TO_4000:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_BW_4000_TO_5000:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_BW_5000_TO_6000:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_CALLED__RATE_LIMIT__RATE_LIMIT_FOREGROUND_24_HRS_UNDER_2000:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED:I = 0x283

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__API_METHOD_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__CAN_CONNECT_MATCHING_APPS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__CREATE_CONNECT_MATCHING_APPS_INTENT:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__CREATE_MEDICAL_DATA_SOURCE:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__DELETE_DATA:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__DELETE_MEDICAL_DATA_SOURCE_WITH_DATA:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_IDS:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__GET_CHANGES:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__GET_CHANGES_TOKEN:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__GET_GRANTED_PERMISSIONS:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_IDS:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_REQUESTS:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__INSERT_DATA:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__READ_AGGREGATED_DATA:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__READ_DATA:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__READ_MEDICAL_RESOURCES_BY_IDS:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__READ_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__REVOKE_ALL_PERMISSIONS:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__UPDATE_DATA:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_METHOD__UPSERT_MEDICAL_RESOURCES:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_STATUS__ERROR:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__API_STATUS__SUCCESS:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FIVE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_FOUR__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_ONE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_SIX__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_THREE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_API_INVOKED__DATA_TYPE_TWO__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED:I = 0x271

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED__SOURCE__SOURCE_DEEP_LINK:I = 0x1

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED__SOURCE__SOURCE_DYNAMIC_SETTINGS:I = 0x2

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED__SOURCE__SOURCE_MAIN_ACTION:I = 0x4

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED__SOURCE__SOURCE_QUICK_SETTINGS:I = 0x3

.field public static final blacklist HEALTH_CONNECT_APP_OPENED_REPORTED__SOURCE__SOURCE_UNKNOWN_ENTRY_POINT:I = 0x0

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED:I = 0x4b3

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__BACKUP_AGENT_OPERATION__AGENT_OPERATION_BACKUP:I = 0x1

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__BACKUP_AGENT_OPERATION__AGENT_OPERATION_FULL_BACKUP:I = 0x2

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__BACKUP_AGENT_OPERATION__AGENT_OPERATION_RESTORE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__BACKUP_AGENT_OPERATION__AGENT_OPERATION_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__ERROR__AGENT_ERROR_STAGING_FAILED_EXCEPTION:I = 0x1

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__ERROR__AGENT_ERROR_TIMEOUT_EXCEPTION:I = 0x2

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__ERROR__AGENT_ERROR_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__STATUS__AGENT_STATUS_FAILURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__STATUS__AGENT_STATUS_STARTED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__STATUS__AGENT_STATUS_SUCCESS:I = 0x2

.field public static final blacklist HEALTH_CONNECT_BACKUP_AGENT_EVENT_REPORTED__STATUS__AGENT_STATUS_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED:I = 0x3ff

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__BACKUP_TYPE__DATA_BACKUP_TYPE_FULL:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__BACKUP_TYPE__DATA_BACKUP_TYPE_INCREMENTAL:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__BACKUP_TYPE__DATA_BACKUP_TYPE_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_ERROR_INVALID_REQUEST:I = 0x5

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_ERROR_NONE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_ERROR_PARTIAL_BACKUP:I = 0x3

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_ERROR_UNKNOWN:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_ERROR_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_BACKUP_INVOKED__STATUS__DATA_BACKUP_STATUS_STARTED:I = 0x4

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS:I = 0x48d

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__DATA_STATE__DATA_STATE_ACTIVE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__DATA_STATE__DATA_STATE_PASSIVE:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__DATA_STATE__DATA_STATE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_ACTIVE_CALORIES_BURNED:I = 0x9

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_CYCLING_CADENCE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_DISTANCE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_ELEVATION_GAINED:I = 0xb

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_FLOORS_CLIMBED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_HEART_RATE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_HRV_RMSSD:I = 0xc

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_OXYGEN_SATURATION:I = 0xf

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_POWER:I = 0x3

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_RESPIRATORY_RATE:I = 0xe

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_SKIN_TEMPERATURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_SPEED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_STEPS:I = 0x7

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_STEPS_CADENCE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_TOTAL_CALORIES_BURNED:I = 0xa

.field public static final blacklist HEALTH_CONNECT_DATA_GRANULARITY_STATS__GRANULARITY_DATA_TYPE__GRANULARITY_DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED:I = 0x401

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_ERROR_CONVERSION_FAILED:I = 0x3

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_ERROR_NONE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_ERROR_PARTIAL_RESTORE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_ERROR_UNKNOWN:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_ERROR_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DATA_RESTORE_INVOKED__STATUS__DATA_RESTORE_STATUS_STARTED:I = 0x5

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS:I = 0x488

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_DEVICE_INFO_STATS__DATA_TYPE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS:I = 0x3da

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ_OR_WRITE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__READ__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__SHARED__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_ECOSYSTEM_STATS__WRITE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_EXPORT_IMPORT_STATS_REPORTED:I = 0x397

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED:I = 0x38b

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_ERROR_LOST_FILE_ACCESS:I = 0x4

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_ERROR_NONE:I = 0x2

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_ERROR_OUT_OF_STORAGE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_ERROR_UNKNOWN:I = 0x3

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_STARTED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_EXPORT_INVOKED__STATUS__EXPORT_STATUS_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED:I = 0x396

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_ERROR_NONE:I = 0x2

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_ERROR_UNKNOWN:I = 0x3

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_ERROR_VERSION_MISMATCH:I = 0x5

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_ERROR_WRONG_FILE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_STARTED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_IMPORT_INVOKED__STATUS__IMPORT_STATUS_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_LATENCY_STATS:I = 0x474

.field public static final blacklist HEALTH_CONNECT_LATENCY_STATS__SESSION_DATA_TYPE__SESSION_DATA_TYPE_EXERCISE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_LATENCY_STATS__SESSION_DATA_TYPE__SESSION_DATA_TYPE_SLEEP:I = 0x2

.field public static final blacklist HEALTH_CONNECT_LATENCY_STATS__SESSION_DATA_TYPE__SESSION_DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED:I = 0x400

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_ERROR_COLLATION_FAILED:I = 0x3

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_ERROR_NONE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_ERROR_PARTIAL_BACKUP:I = 0x4

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_ERROR_UNKNOWN:I = 0x2

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_ERROR_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_METADATA_BACKUP_INVOKED__STATUS__METADATA_BACKUP_STATUS_STARTED:I = 0x5

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED:I = 0x402

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_ERROR_CONVERSION_FAILED:I = 0x3

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_ERROR_NONE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_ERROR_PARTIAL_RESTORE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_ERROR_UNKNOWN:I = 0x2

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_ERROR_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_METADATA_RESTORE_INVOKED__STATUS__METADATA_RESTORE_STATUS_STARTED:I = 0x5

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED:I = 0x48f

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__LAST_ERROR_CODE__NATIVE_TRACKING_ERROR_CODE_NONE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__LAST_ERROR_CODE__NATIVE_TRACKING_ERROR_CODE_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__NATIVE_DATA_TYPES_ACTIVE__NATIVE_TRACKING_DATA_TYPE_STEPS:I = 0x1

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__NATIVE_DATA_TYPES_ACTIVE__NATIVE_TRACKING_DATA_TYPE_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__NATIVE_DATA_TYPES_DISABLED__NATIVE_TRACKING_DATA_TYPE_STEPS:I = 0x1

.field public static final blacklist HEALTH_CONNECT_NATIVE_TRACKING_STATS_REPORTED__NATIVE_DATA_TYPES_DISABLED__NATIVE_TRACKING_DATA_TYPE_UNSPECIFIED:I = 0x0

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION:I = 0x451

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ACTION__NOTIFICATION_ACTION_CHANNEL_BLOCKED:I = 0x4

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ACTION__NOTIFICATION_ACTION_CLICKED:I = 0x3

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ACTION__NOTIFICATION_ACTION_DISMISSED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ACTION__NOTIFICATION_ACTION_SENT:I = 0x1

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ACTION__NOTIFICATION_ACTION_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ID__NOTIFICATION_ID_ONE_APP_CONNECTED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ID__NOTIFICATION_ID_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_NOTIFICATION__NOTIFICATION_ID__NOTIFICATION_ID_ZERO_APPS_CONNECTED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_PERMISSION_STATS:I = 0x3c3

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED:I = 0x3d4

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__API_METHOD_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__CAN_CONNECT_MATCHING_APPS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__CREATE_CONNECT_MATCHING_APPS_INTENT:I = 0x14

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__CREATE_MEDICAL_DATA_SOURCE:I = 0xa

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__DELETE_DATA:I = 0x1

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__DELETE_MEDICAL_DATA_SOURCE_WITH_DATA:I = 0xd

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_IDS:I = 0x11

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__DELETE_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x12

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__GET_CHANGES:I = 0x2

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__GET_CHANGES_TOKEN:I = 0x3

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__GET_GRANTED_PERMISSIONS:I = 0x4

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_IDS:I = 0xb

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__GET_MEDICAL_DATA_SOURCES_BY_REQUESTS:I = 0xc

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__INSERT_DATA:I = 0x5

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__READ_AGGREGATED_DATA:I = 0x6

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__READ_DATA:I = 0x7

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__READ_MEDICAL_RESOURCES_BY_IDS:I = 0xf

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__READ_MEDICAL_RESOURCES_BY_REQUESTS:I = 0x10

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__REVOKE_ALL_PERMISSIONS:I = 0x8

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__UPDATE_DATA:I = 0x9

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_METHOD__UPSERT_MEDICAL_RESOURCES:I = 0xe

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_STATUS__ERROR:I = 0x2

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__API_STATUS__SUCCESS:I = 0x1

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_ALLERGIES_INTOLERANCES:I = 0x2

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_CONDITIONS:I = 0x7

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_LABORATORY_RESULTS:I = 0x6

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_MEDICATIONS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_PERSONAL_DETAILS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_PRACTITIONER_DETAILS:I = 0xb

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_PREGNANCY:I = 0x3

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_PROCEDURES:I = 0x8

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_SOCIAL_HISTORY:I = 0x4

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_VACCINES:I = 0x1

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_VISITS:I = 0xc

.field public static final blacklist HEALTH_CONNECT_PHR_API_INVOKED__MEDICAL_RESOURCE_TYPE__MEDICAL_RESOURCE_TYPE_VITAL_SIGNS:I = 0x5

.field public static final blacklist HEALTH_CONNECT_PHR_STORAGE_STATS:I = 0x3d8

.field public static final blacklist HEALTH_CONNECT_PHR_USAGE_STATS:I = 0x3d5

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS:I = 0x485

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__DATA_TYPE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__RECORDING_METHOD__RECORDING_METHOD_ACTIVE_RECORDED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__RECORDING_METHOD__RECORDING_METHOD_MANUAL:I = 0x3

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__RECORDING_METHOD__RECORDING_METHOD_PASSIVE_RECORDED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_RECORDING_METHOD_STATS__RECORDING_METHOD__RECORDING_METHOD_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_RESTORE_ELIGIBILITY_CHECKED:I = 0x403

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS:I = 0x3d9

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__ACTIVE_CALORIES_BURNED:I = 0x2

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__ACTIVITY_INTENSITY:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__ALCOHOL_CONSUMPTION:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BASAL_BODY_TEMPERATURE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BASAL_METABOLIC_RATE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BLOOD_GLUCOSE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BLOOD_PRESSURE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BODY_FAT:I = 0x7

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BODY_TEMPERATURE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BODY_WATER_MASS:I = 0x26

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__BONE_MASS:I = 0x9

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__CERVICAL_MUCUS:I = 0xa

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__CYCLE_PHASES:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__CYCLING_PEDALING_CADENCE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__DATA_TYPE_NOT_ASSIGNED:I = 0x1

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__DATA_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__DISTANCE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__ELEVATION_GAINED:I = 0xd

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__EXERCISE_SESSION:I = 0xe

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__FLOORS_CLIMBED:I = 0xf

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__HEART_RATE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__HEART_RATE_VARIABILITY_RMSSD:I = 0x27

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__HEIGHT:I = 0x11

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__HYDRATION:I = 0x12

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__INTERMENSTRUAL_BLEEDING:I = 0x28

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__LEAN_BODY_MASS:I = 0x13

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__MENSTRUATION_FLOW:I = 0x14

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__MENSTRUATION_PERIOD:I = 0x29

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__MINDFULNESS_SESSION:I = 0x25

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__NICOTINE_INTAKE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__NUTRITION:I = 0x15

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__OVULATION_TEST:I = 0x16

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__OXYGEN_SATURATION:I = 0x17

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__PLANNED_EXERCISE_SESSION:I = 0x24

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__POWER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__RESPIRATORY_RATE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__RESTING_HEART_RATE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__SEXUAL_ACTIVITY:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__SKIN_TEMPERATURE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__SLEEP_SESSION:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__SPEED:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__STEPS:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__STEPS_CADENCE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__SYMPTOMS:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__TOTAL_CALORIES_BURNED:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__VO2_MAX:I = 0x20

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__WEIGHT:I = 0x21

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__DATA_TYPE__WHEELCHAIR_PUSHES:I = 0x22

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__METRIC_TYPE__METRIC_TYPE_DIRECTIONAL_PAIRING:I = 0x1

.field public static final blacklist HEALTH_CONNECT_RESTRICTED_ECOSYSTEM_STATS__METRIC_TYPE__METRIC_TYPE_DIRECTIONAL_PAIRING_PER_DATA_TYPE:I = 0x0

.field public static final blacklist HEALTH_CONNECT_STORAGE_STATS:I = 0x26a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION:I = 0x26f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ADDITIONAL_ACCESS_BUTTON:I = 0xaf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ADD_AN_APP_BUTTON:I = 0x9f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AGGREGATION_DATA_VIEW:I = 0x33

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_ALL_PERMISSIONS_SWITCH_ACTIVE:I = 0x4b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_ALL_PERMISSIONS_SWITCH_INACTIVE:I = 0x4c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_ALL_SWITCH:I = 0x5a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_BACKGROUND_READ_BUTTON:I = 0xc8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_COMBINED_ADDITIONAL_PERMISSIONS_BUTTON:I = 0xc6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_HISTORY_READ_BUTTON:I = 0xca

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_PERMISSIONS_BUTTON:I = 0x58

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ALLOW_WRITE_HEALTH_RECORDS_BUTTON:I = 0x11e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_DENIED_DIALOG_CONTAINER:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_DENIED_DIALOG_GOT_IT_BUTTON:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_FILTER_BUTTON:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_PERMISSIONS_BUTTON:I = 0x1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_RATIONALE_LINK:I = 0x5c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_SOURCE_BUTTON:I = 0x9e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_WITHOUT_ONBOARDING_BUTTON:I = 0x131

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__APP_WITH_ONBOARDING_BUTTON:I = 0x130

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_BUTTON:I = 0x21

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_CONFIRMATION_DIALOG_CONTAINER:I = 0x29

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_CONFIRMATION_DIALOG_DONE_BUTTON:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_DIALOG_CANCEL_BUTTON:I = 0x27

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_DIALOG_CONFIRM_BUTTON:I = 0x28

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_DIALOG_CONTAINER:I = 0x26

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_EIGHTEEN_MONTHS_BUTTON:I = 0x24

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_NEVER_BUTTON:I = 0x25

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__AUTO_DELETE_THREE_MONTHS_BUTTON:I = 0x23

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BACKGROUND_READ_BUTTON:I = 0xcc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BACKUP_AND_RESTORE_BUTTON:I = 0xd4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BACKUP_DATA_BUTTON:I = 0x5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BLOCKED_APP_DIALOG_CONTAINER:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BLOCKED_APP_DIALOG_GOT_IT_BUTTON:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BROWSE_DATA_BUTTON:I = 0xf2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__BROWSE_HEALTH_RECORDS_BUTTON:I = 0x115

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CALORIES_BUTTON:I = 0x46

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_BACKGROUND_READ_BUTTON:I = 0xc9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_BUTTON:I = 0x3e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_COMBINED_ADDITIONAL_PERMISSIONS_BUTTON:I = 0xc7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_HISTORY_READ_BUTTON:I = 0xcb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_PERMISSIONS_BUTTON:I = 0x59

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CANCEL_WRITE_HEALTH_RECORDS_BUTTON:I = 0x11f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CATEGORY_BUTTON:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CELSIUS_BUTTON:I = 0x48

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CENTIMETERS_BUTTON:I = 0x3f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHANGE_UNITS_DISTANCE_BUTTON:I = 0x3b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHANGE_UNITS_ENERGY_BUTTON:I = 0x3c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHANGE_UNITS_HEIGHT_BUTTON:I = 0x39

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHANGE_UNITS_TEMPERATURE_BUTTON:I = 0x3d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHANGE_UNITS_WEIGHT_BUTTON:I = 0x3a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CHECK_FOR_UPDATES_BUTTON:I = 0xf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECTED_APP_BUTTON:I = 0xa

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECTED_APP_HOME_SCREEN_BUTTON:I = 0x148

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECT_FIRST_TWO_APPS_ONBOARDING_SET_UP_LATER_BUTTON:I = 0x132

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECT_MORE_APPS_BANNER:I = 0x10e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECT_MORE_APPS_BANNER_DISMISS_BUTTON:I = 0x10f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECT_MORE_APPS_BANNER_SET_UP_BUTTON:I = 0x110

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__CONNECT_SECOND_APP_ONBOARDING_SET_UP_LATER_BUTTON:I = 0x133

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_ACCESS_APP_BUTTON:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_ACCESS_INACTIVE_APP_BUTTON:I = 0x30

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_AND_ACCESS_BUTTON:I = 0x2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_ENTRY_DELETE_BUTTON:I = 0x75

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_ENTRY_VIEW:I = 0x34

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG:I = 0xa9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG_CANCEL_BUTTON:I = 0xaa

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG_CONTINUE_BUTTON:I = 0xab

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_FAILED_BANNER:I = 0xa7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_FAILED_BANNER_BUTTON:I = 0xa8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_IN_PROGRESS_DIALOG_BUTTON:I = 0xb7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_IN_PROGRESS_DIALOG_CONTAINER:I = 0xb6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_SUCCESS_SNACKBAR:I = 0xac

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_BANNER:I = 0xa4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_BANNER_UPDATE_BUTTON:I = 0xa5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_CANCEL_RESTORE_BUTTON:I = 0xa6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_SOURCES_AND_PRIORITY_BUTTON:I = 0x9a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_SOURCES_MENU_BUTTON:I = 0xf7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_TOTALS_CARD:I = 0x9d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATA_TYPE_SPINNER_BUTTON:I = 0x9c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATE_VIEW_SPINNER_DAY:I = 0xfd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATE_VIEW_SPINNER_WEEK:I = 0xfe

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DATE_VIEW_SPINNER_YEAR:I = 0xff

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETE_ALL_DATA_BUTTON:I = 0x22

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETE_APP_DATA_BUTTON:I = 0x4f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETE_CATEGORY_DATA_BUTTON:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETE_MENU_BUTTON:I = 0xfa

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETE_THIS_DATA_BUTTON:I = 0x32

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_CONFIRMATION_CANCEL_BUTTON:I = 0x66

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_CONFIRMATION_CONTAINER:I = 0x64

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_CONFIRMATION_DELETE_BUTTON:I = 0x67

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_CONFIRMATION_GO_BACK_BUTTON:I = 0x65

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_CONFIRMATION_REMOVE_APP_PERMISSIONS_BUTTON:I = 0x68

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_ERROR_CLOSE_BUTTON:I = 0x6d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_ERROR_CONTAINER:I = 0x6c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_ERROR_TRY_AGAIN_BUTTON:I = 0x6e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_IN_PROGRESS_CONTAINER:I = 0x69

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_SUCCESS_CONTAINER:I = 0x6a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_SUCCESS_DONE_BUTTON:I = 0x6b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_ALL_DATA_BUTTON:I = 0x61

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_CANCEL_BUTTON:I = 0x62

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_CONTAINER:I = 0x5d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_24_HOURS_BUTTON:I = 0x5e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_30_DAYS_BUTTON:I = 0x60

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_7_DAYS_BUTTON:I = 0x5f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DELETION_DIALOG_TIME_RANGE_NEXT_BUTTON:I = 0x63

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DENIED_APPS_BANNER:I = 0x16

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DENIED_APPS_DIALOG_CONTAINER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DENIED_APPS_DIALOG_GOT_IT_BUTTON:I = 0x19

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DENIED_APPS_SEE_DETAILS_BUTTON:I = 0x17

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DEVICES_BUTTON:I = 0x152

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_CONTAINER:I = 0xc0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_NEGATIVE_BUTTON:I = 0xc2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_POSITIVE_BUTTON:I = 0xc1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_CANCEL_BUTTON:I = 0x56

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_CONTAINER:I = 0x55

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_DELETE_CHECKBOX:I = 0x120

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_REMOVE_ALL_BUTTON:I = 0x57

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_APP_DIALOG_CANCEL_BUTTON:I = 0x52

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_APP_DIALOG_CONFIRM_BUTTON:I = 0x53

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_APP_DIALOG_CONTAINER:I = 0x51

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__DISCONNECT_APP_DIALOG_DELETE_CHECKBOX:I = 0x54

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EDIT_SOURCE_LIST_BUTTON:I = 0xa0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ELEMENT_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_CONTAINER:I = 0xbd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_NEGATIVE_BUTTON:I = 0xbf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_POSITIVE_BUTTON:I = 0xbe

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTER_DELETION_STATE_MENU_BUTTON:I = 0xf8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTER_EMPTY_STATE_HIDE_SYSTEM_MENU:I = 0x145

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTER_EMPTY_STATE_SHOW_SYSTEM_MENU:I = 0x144

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTER_EXISTING_APPS_STATE_HIDE_SYSTEM_MENU:I = 0x147

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTER_EXISTING_APPS_STATE_SHOW_SYSTEM_MENU:I = 0x146

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTRY_BUTTON_NO_CHECKBOX:I = 0xfc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ENTRY_BUTTON_WITH_CHECKBOX:I = 0xfb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ERROR_PAGE_STATE:I = 0x97

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_PERFORMANCE_GOAL_ENTRY_VIEW:I = 0xd0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTES_BUTTON:I = 0xb0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTES_DIALOG_ALLOW_ALL_BUTTON:I = 0xb1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTES_DIALOG_ASK_BUTTON:I = 0xb2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTES_DIALOG_CONTAINER:I = 0xb4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTES_DIALOG_DENY_BUTTON:I = 0xb3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_ALLOW_BUTTON:I = 0x7e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_ALWAYS_ALLOW_BUTTON:I = 0xc3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_CONTAINER:I = 0x7b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_DONT_ALLOW_BUTTON:I = 0x7f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_INFORMATION_BUTTON:I = 0x7c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_DIALOG_ROUTE_VIEW:I = 0x7d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_EDUCATION_DIALOG_BACK_BUTTON:I = 0x81

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_ROUTE_EDUCATION_DIALOG_CONTAINER:I = 0x80

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_SESSION_ENTRY_BUTTON:I = 0x35

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_SESSION_ENTRY_DETAILS_VIEW:I = 0x77

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXERCISE_SESSION_MAP_VIEW:I = 0xba

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXIT_DELETION_STATE_MENU_BUTTON:I = 0xf9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPANDABLE_PREFERENCE:I = 0x153

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_CONTROL_SWITCH_OFF:I = 0xea

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_CONTROL_SWITCH_ON:I = 0xe9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_DATA_BUTTON:I = 0x20

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_DESTINATION_BACK_BUTTON:I = 0xdc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_DESTINATION_DOCUMENT_PROVIDER_BUTTON:I = 0xde

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_DESTINATION_NEXT_BUTTON:I = 0xdd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_ERROR_BANNER:I = 0xe5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_ERROR_BANNER_BUTTON:I = 0xee

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_FREQUENCY_BACK_BUTTON:I = 0xda

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_FREQUENCY_DAILY_BUTTON:I = 0xd7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_FREQUENCY_MONTHLY_BUTTON:I = 0xd9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_FREQUENCY_NEXT_BUTTON:I = 0xdb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_FREQUENCY_WEEKLY_BUTTON:I = 0xd8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_DAILY:I = 0xeb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_MONTHLY:I = 0xed

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_WEEKLY:I = 0xec

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FAHRENHEIT_BUTTON:I = 0x49

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FEET_AND_INCHES_BUTTON:I = 0x40

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_ALLOW_ALL_BUTTON:I = 0x138

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_BACK_BUTTON:I = 0x136

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_DONE_BUTTON:I = 0x137

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_LEARN_MORE_LINK:I = 0x13a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_PERMISSION_BUTTON:I = 0x139

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_APP_ONBOARDING_PRIVACY_POLICY_LINK:I = 0x13b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FITNESS_PERMISSIONS_BUTTON:I = 0x117

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FORMATTED_SECTION_CONTENT_VIEW:I = 0xcf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__FORMATTED_SECTION_TITLE_VIEW:I = 0xc5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__HELP_AND_FEEDBACK_BUTTON:I = 0xe

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__HISTORY_READ_BUTTON:I = 0xcd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__HOME_SCREEN_FOOTER:I = 0x14c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__HOME_SCREEN_FOOTER_LINK:I = 0x14d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_CONFIRMATION_CANCEL_BUTTON:I = 0xe2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_CONFIRMATION_CONTAINER:I = 0xe4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_CONFIRMATION_DONE_BUTTON:I = 0xe3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_GENERAL_ERROR_BANNER:I = 0xe6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_GENERAL_ERROR_BANNER_BUTTON:I = 0xef

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIAGLOG_CONTAINER:I = 0x125

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIALOG_CANCEL_BUTTON:I = 0x127

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIALOG_CONFIRM_BUTTON:I = 0x128

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_RADIO_BUTTON:I = 0x126

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_CANCEL_BUTTON:I = 0xdf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_DOCUMENT_PROVIDER_BUTTON:I = 0xe1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_SOURCE_LOCATION_NEXT_BUTTON:I = 0xe0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_VERSION_MISMATCH_ERROR_BANNER:I = 0xe7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_VERSION_MISMATCH_ERROR_BANNER_BUTTON:I = 0xf0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_WRONG_FILE_ERROR_BANNER:I = 0xe8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__IMPORT_WRONG_FILE_ERROR_BANNER_BUTTON:I = 0xf1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_BUTTON:I = 0xbb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_DELETE_BUTTON:I = 0xc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_DIALOG_CONTAINER:I = 0x12

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_DIALOG_DELETE_BUTTON:I = 0x15

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_DIALOG_GO_BACK_BUTTON:I = 0x14

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__INACTIVE_APP_DIALOG_REMOVE_PERMISSIONS_BUTTON:I = 0x13

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__KELVIN_BUTTON:I = 0x4a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__KILOGRAMS_BUTTON:I = 0x41

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__KILOJOULES_BUTTON:I = 0x47

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__KILOMETERS_BUTTON:I = 0x44

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__LOADING_PAGE_STATE:I = 0x96

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__LOCK_SCREEN_BANNER:I = 0x11a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__LOCK_SCREEN_BANNER_BUTTON:I = 0x11b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__LOCK_SCREEN_BANNER_DISMISS_BUTTON:I = 0x11c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MANAGE_DATA_BUTTON:I = 0x99

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MANAGE_PERMISSIONS_FLOATING_BUTTON:I = 0x8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MATCHMAKING_SCREEN_FOOTER:I = 0x156

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MATCHMAKING_SCREEN_FOOTER_LINK:I = 0x157

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MATCHMAKING_SCREEN_HEADER:I = 0x154

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MATCHMAKING_SCREEN_HEADER_ICON_VIEW:I = 0x155

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MEDICAL_PERMISSIONS_BUTTON:I = 0x118

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MEDICAL_RECORDS_HEADER:I = 0x150

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MEDICAL_RECORDS_HEADER_LINK:I = 0x151

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_APP_UPDATE_APP_BUTTON:I = 0xad

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_APP_UPDATE_BANNER:I = 0x94

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_APP_UPDATE_BUTTON:I = 0x95

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_APP_UPDATE_DISMISS_BUTTON:I = 0xb5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_APP_UPDATE_LEARN_MORE_BUTTON:I = 0xae

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_DONE_DIALOG_BUTTON:I = 0x8a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_DONE_DIALOG_CONTAINER:I = 0x89

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_IN_PROGRESS_DIALOG_BUTTON:I = 0x8c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_IN_PROGRESS_DIALOG_CONTAINER:I = 0x8b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_NOT_COMPLETE_DIALOG_BUTTON:I = 0x91

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_NOT_COMPLETE_DIALOG_CONTAINER:I = 0x90

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_PAUSED_CANCEL_BUTTON:I = 0xb9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_PAUSED_CONTINUE_BUTTON:I = 0xb8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_PENDING_DIALOG_CANCEL_BUTTON:I = 0x8e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_PENDING_DIALOG_CONTAINER:I = 0x8d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_PENDING_DIALOG_CONTINUE_BUTTON:I = 0x8f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_RESUME_BANNER:I = 0x92

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_RESUME_BANNER_BUTTON:I = 0x93

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_UPDATE_NEEDED_CANCEL_BUTTON:I = 0x86

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MIGRATION_UPDATE_NEEDED_UPDATE_BUTTON:I = 0x85

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MILES_BUTTON:I = 0x45

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MORE_ABOUT_HEALTH_CONNECT_BUTTON:I = 0x13c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MOVE_APP_SOURCE_DOWN_MENU_BUTTON:I = 0x122

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__MOVE_APP_SOURCE_UP_MENU_BUTTON:I = 0x123

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NATIVE_STEPS_BANNER:I = 0x141

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NATIVE_STEPS_BANNER_DISMISS_BUTTON:I = 0x142

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NATIVE_STEPS_BANNER_REVIEW_BUTTON:I = 0x143

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NEXT_DAY_BUTTON:I = 0x36

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NOT_CONNECTED_APP_BUTTON:I = 0xb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NOT_CONNECTED_APP_HOME_SCREEN_BUTTON:I = 0x149

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NO_APPS_AVAILABLE_HEADER:I = 0x14e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__NO_APPS_AVAILABLE_LINK:I = 0x14f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_APP_BUTTON:I = 0x134

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_COMPLETED_BUTTON:I = 0x6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_CONNECTED_APP_BUTTON:I = 0x13d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_DONE_BUTTON:I = 0x135

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_GO_BACK_BUTTON:I = 0x7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONBOARDING_MESSAGE_WITH_PHR:I = 0x114

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONE_APP_CONNECTED_BANNER:I = 0x12d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONE_APP_CONNECTED_BANNER_DISMISS_BUTTON:I = 0x12e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ONE_APP_CONNECTED_BANNER_SET_UP_BUTTON:I = 0x12f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__OPEN_APP_SOURCE_MENU_BUTTON:I = 0x121

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_SWITCH:I = 0x5b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_SWITCH_ACTIVE:I = 0x4d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_SWITCH_INACTIVE:I = 0x4e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_TYPE_BUTTON:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_TYPE_BUTTON_NO_CHECKBOX:I = 0xf4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PERMISSION_TYPE_BUTTON_WITH_CHECKBOX:I = 0xf3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PLANNED_EXERCISE_BLOCK_ENTRY_VIEW:I = 0xd2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PLANNED_EXERCISE_SESSION_ENTRY_BUTTON:I = 0xd1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PLANNED_EXERCISE_STEP_ENTRY_VIEW:I = 0xd3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__POTENTIAL_PRIORITY_APP_BUTTON:I = 0xa1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__POUNDS_BUTTON:I = 0x42

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PRETTY_FHIR_GROUP_CONTAINER:I = 0x140

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PRETTY_FHIR_HEADER_CONTAINER:I = 0x13f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PRETTY_FHIR_VIEW_SOURCE_DATA_BUTTON:I = 0x13e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PREVIOUS_DAY_BUTTON:I = 0x37

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__PRIVACY_POLICY_LINK:I = 0x50

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__RAW_FHIR_RESOURCE:I = 0x11d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__RECENT_ACCESS_BUTTON:I = 0x14b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__RECENT_ACCESS_ENTRY:I = 0x4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REMOVE_ALL_APPS_PERMISSIONS_BUTTON:I = 0xd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REMOVE_ALL_PERMISSIONS_BUTTON:I = 0x119

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REMOVE_APP_SOURCE_BUTTON:I = 0xa3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REMOVE_APP_SOURCE_MENU_BUTTON:I = 0x124

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REORDER_APP_SOURCE_BUTTON:I = 0xa2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REQUEST_PERMISSIONS_HEADER:I = 0x129

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__RESTORE_DATA_BUTTON:I = 0xd6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__REVERSE_SESSION_DETAIL_ENTRY_VIEW:I = 0xc4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SCHEDULED_EXPORT_BUTTON:I = 0xd5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEARCH_BUTTON:I = 0x9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_ALL_CATEGORIES_BUTTON:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_ALL_COMPATIBLE_APPS_BUTTON:I = 0x10

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_ALL_CONNECTED_APPS_HOME_SCREEN_BUTTON:I = 0x14a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_ALL_ENTRIES_BUTTON:I = 0x31

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_ALL_RECENT_ACCESS_BUTTON:I = 0x3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_APP_DATA_BUTTON:I = 0x100

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER:I = 0x111

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER_APP_STORE_BUTTON:I = 0x113

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER_DISMISS_BUTTON:I = 0x112

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SELECT_ALL_BUTTON:I = 0xf5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SELECT_DATE_BUTTON:I = 0x38

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SEND_FEEDBACK_BUTTON:I = 0xbc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SESSION_DETAIL_ENTRY_VIEW:I = 0x79

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SESSION_DETAIL_HEADER_VIEW:I = 0x7a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SET_APP_PRIORITY_BUTTON:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SET_APP_PRIORITY_DIALOG_CANCEL_BUTTON:I = 0x83

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SET_APP_PRIORITY_DIALOG_CONTAINER:I = 0x82

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SET_APP_PRIORITY_DIALOG_SAVE_BUTTON:I = 0x84

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SET_UNITS_BUTTON:I = 0x9b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SLEEP_SESSION_ENTRY_BUTTON:I = 0x76

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SLEEP_SESSION_ENTRY_DETAILS_VIEW:I = 0x78

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__START_USING_HC_BANNER:I = 0x10b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__START_USING_HC_BANNER_DISMISS_BUTTON:I = 0x10c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__START_USING_HC_BANNER_SET_UP_BUTTON:I = 0x10d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__STONES_BUTTON:I = 0x43

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__SUCCESS_DELETION_DIALOG_SEE_CONNECTED_APPS_BUTTON:I = 0xf6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__TOOLBAR_HELP_BUTTON:I = 0x6f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__TOOLBAR_OPEN_SOURCE_LICENSE_BUTTON:I = 0x72

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__TOOLBAR_SETTINGS_BUTTON:I = 0x71

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_BANNER:I = 0x101

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_BANNER_BUTTON:I = 0x102

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_BUTTON:I = 0x10a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_DIALOG:I = 0x104

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_DIALOG_NEGATIVE_BUTTON:I = 0x106

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_DIALOG_NEUTRAL_BUTTON:I = 0x107

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_DIALOG_POSITIVE_BUTTON:I = 0x105

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_HEALTH_PREFERENCE:I = 0x103

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_SWITCH_ACTIVE_PREFERENCE:I = 0x108

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__UNKNOWN_SWITCH_INACTIVE_PREFERENCE:I = 0x109

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__WITH_DATA_PAGE_STATE:I = 0x98

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ZERO_APPS_CONNECTED_BANNER:I = 0x12a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ZERO_APPS_CONNECTED_BANNER_DISMISS_BUTTON:I = 0x12b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__ELEMENT__ZERO_APPS_CONNECTED_BANNER_SET_UP_BUTTON:I = 0x12c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ADDITIONAL_ACCESS_PAGE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ADD_AN_APP_PAGE:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ALL_CATEGORIES_PAGE:I = 0xf

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ALL_DATA_PAGE:I = 0x29

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ALL_MEDICAL_DATA_PAGE:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ALMOST_DONE_PAGE:I = 0x3a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__APP_ACCESS_PAGE:I = 0xd

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__APP_DATA_PAGE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__APP_ENTRIES_PAGE:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__APP_PERMISSIONS_EMPTY_STATE_PAGE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__APP_PERMISSIONS_PAGE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__AUTO_DELETE_PAGE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__BACKUP_AND_RESTORE_PAGE:I = 0x24

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__CATEGORIES_PAGE:I = 0x7

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__COMBINED_ALL_DATA_PAGE:I = 0x3d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__COMBINED_APP_ACCESS_PAGE:I = 0x33

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__CONNECT_ONE_APP_ONBOARDING_PAGE:I = 0x39

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__CONNECT_TWO_APPS_ONBOARDING_PAGE:I = 0x38

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__DATA_ACCESS_PAGE:I = 0xa

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__DATA_ENTRIES_PAGE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__DATA_RESTORE_IN_PROGRESS_PAGE:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__DATA_SOURCES_PAGE:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ENTRY_DETAILS_PAGE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__EXPORT_DESTINATION_PAGE:I = 0x26

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__EXPORT_FREQUENCY_PAGE:I = 0x25

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__EXPORT_SETTINGS_PAGE:I = 0x27

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__FITNESS_APP_ONBOARDING_PAGE:I = 0x3b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__HELP_AND_FEEDBACK_PAGE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__HOME_PAGE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__IMPORT_SOURCE_LOCATION_PAGE:I = 0x28

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MANAGE_DATA_PAGE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MANAGE_PERMISSIONS_PAGE:I = 0x13

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MATCHMAKING_PAGE:I = 0x41

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MEDICAL_APP_ACCESS_PAGE:I = 0x34

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MIGRATION_APP_UPDATE_NEEDED_PAGE:I = 0x16

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MIGRATION_IN_PROGRESS_PAGE:I = 0x15

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MIGRATION_MODULE_UPDATE_NEEDED_PAGE:I = 0x17

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__MIGRATION_PAUSED_PAGE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__NEW_HOME_PAGE:I = 0x40

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__ONBOARDING_PAGE:I = 0x2

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__PAGE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__PERMISSION_TYPES_PAGE:I = 0x9

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__PRETTY_FHIR_PAGE:I = 0x3c

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__RAW_FHIR_PAGE:I = 0x31

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__RECENT_ACCESS_PAGE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_BACKGROUND_READ_PERMISSION_PAGE:I = 0x22

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_COMBINED_ADDITIONAL_PERMISSIONS_PAGE:I = 0x21

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_HISTORY_READ_PERMISSION_PAGE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_MEDICAL_PERMISSIONS_PAGE:I = 0x32

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_PERMISSIONS_PAGE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__REQUEST_WRITE_MEDICAL_PERMISSION_PAGE:I = 0x37

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__SEARCH_APPS_PAGE:I = 0x20

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__SETTINGS_MANAGE_APP_PERMISSIONS_PAGE:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__SETTINGS_MANAGE_COMBINED_APP_PERMISSIONS_PAGE:I = 0x35

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__SETTINGS_MANAGE_MEDICAL_APP_PERMISSIONS_PAGE:I = 0x36

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__SETTINGS_MANAGE_PERMISSIONS_PAGE:I = 0x14

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__TAB_ACCESS_PAGE:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__TAB_ENTRIES_PAGE:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__TAB_MEDICAL_ACCESS_PAGE:I = 0x30

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__TAB_MEDICAL_ENTRIES_PAGE:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_UI_IMPRESSION__PAGE__UNITS_PAGE:I = 0xe

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION:I = 0x270

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ACTION__ACTION_CLICK:I = 0x1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ACTION__ACTION_DISMISS:I = 0x4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ACTION__ACTION_TOGGLE_OFF:I = 0x3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ACTION__ACTION_TOGGLE_ON:I = 0x2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ACTION__ACTION_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ADDITIONAL_ACCESS_BUTTON:I = 0xaf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ADD_AN_APP_BUTTON:I = 0x9f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AGGREGATION_DATA_VIEW:I = 0x33

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_ALL_PERMISSIONS_SWITCH_ACTIVE:I = 0x4b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_ALL_PERMISSIONS_SWITCH_INACTIVE:I = 0x4c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_ALL_SWITCH:I = 0x5a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_BACKGROUND_READ_BUTTON:I = 0xc8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_COMBINED_ADDITIONAL_PERMISSIONS_BUTTON:I = 0xc6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_HISTORY_READ_BUTTON:I = 0xca

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_PERMISSIONS_BUTTON:I = 0x58

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ALLOW_WRITE_HEALTH_RECORDS_BUTTON:I = 0x11e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_DENIED_DIALOG_CONTAINER:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_DENIED_DIALOG_GOT_IT_BUTTON:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_FILTER_BUTTON:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_PERMISSIONS_BUTTON:I = 0x1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_RATIONALE_LINK:I = 0x5c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_SOURCE_BUTTON:I = 0x9e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_WITHOUT_ONBOARDING_BUTTON:I = 0x131

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__APP_WITH_ONBOARDING_BUTTON:I = 0x130

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_BUTTON:I = 0x21

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_CONFIRMATION_DIALOG_CONTAINER:I = 0x29

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_CONFIRMATION_DIALOG_DONE_BUTTON:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_DIALOG_CANCEL_BUTTON:I = 0x27

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_DIALOG_CONFIRM_BUTTON:I = 0x28

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_DIALOG_CONTAINER:I = 0x26

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_EIGHTEEN_MONTHS_BUTTON:I = 0x24

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_NEVER_BUTTON:I = 0x25

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__AUTO_DELETE_THREE_MONTHS_BUTTON:I = 0x23

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BACKGROUND_READ_BUTTON:I = 0xcc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BACKUP_AND_RESTORE_BUTTON:I = 0xd4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BACKUP_DATA_BUTTON:I = 0x5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BLOCKED_APP_DIALOG_CONTAINER:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BLOCKED_APP_DIALOG_GOT_IT_BUTTON:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BROWSE_DATA_BUTTON:I = 0xf2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__BROWSE_HEALTH_RECORDS_BUTTON:I = 0x115

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CALORIES_BUTTON:I = 0x46

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_BACKGROUND_READ_BUTTON:I = 0xc9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_BUTTON:I = 0x3e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_COMBINED_ADDITIONAL_PERMISSIONS_BUTTON:I = 0xc7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_HISTORY_READ_BUTTON:I = 0xcb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_PERMISSIONS_BUTTON:I = 0x59

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CANCEL_WRITE_HEALTH_RECORDS_BUTTON:I = 0x11f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CATEGORY_BUTTON:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CELSIUS_BUTTON:I = 0x48

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CENTIMETERS_BUTTON:I = 0x3f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHANGE_UNITS_DISTANCE_BUTTON:I = 0x3b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHANGE_UNITS_ENERGY_BUTTON:I = 0x3c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHANGE_UNITS_HEIGHT_BUTTON:I = 0x39

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHANGE_UNITS_TEMPERATURE_BUTTON:I = 0x3d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHANGE_UNITS_WEIGHT_BUTTON:I = 0x3a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CHECK_FOR_UPDATES_BUTTON:I = 0xf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECTED_APP_BUTTON:I = 0xa

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECTED_APP_HOME_SCREEN_BUTTON:I = 0x148

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECT_FIRST_TWO_APPS_ONBOARDING_SET_UP_LATER_BUTTON:I = 0x132

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECT_MORE_APPS_BANNER:I = 0x10e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECT_MORE_APPS_BANNER_DISMISS_BUTTON:I = 0x10f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECT_MORE_APPS_BANNER_SET_UP_BUTTON:I = 0x110

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__CONNECT_SECOND_APP_ONBOARDING_SET_UP_LATER_BUTTON:I = 0x133

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_ACCESS_APP_BUTTON:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_ACCESS_INACTIVE_APP_BUTTON:I = 0x30

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_AND_ACCESS_BUTTON:I = 0x2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_ENTRY_DELETE_BUTTON:I = 0x75

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_ENTRY_VIEW:I = 0x34

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG:I = 0xa9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG_CANCEL_BUTTON:I = 0xaa

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_CANCEL_DIALOG_CONTINUE_BUTTON:I = 0xab

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_FAILED_BANNER:I = 0xa7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_FAILED_BANNER_BUTTON:I = 0xa8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_IN_PROGRESS_DIALOG_BUTTON:I = 0xb7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_IN_PROGRESS_DIALOG_CONTAINER:I = 0xb6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_SUCCESS_SNACKBAR:I = 0xac

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_BANNER:I = 0xa4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_BANNER_UPDATE_BUTTON:I = 0xa5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_RESTORE_UPDATE_NEEDED_CANCEL_RESTORE_BUTTON:I = 0xa6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_SOURCES_AND_PRIORITY_BUTTON:I = 0x9a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_SOURCES_MENU_BUTTON:I = 0xf7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_TOTALS_CARD:I = 0x9d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATA_TYPE_SPINNER_BUTTON:I = 0x9c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATE_VIEW_SPINNER_DAY:I = 0xfd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATE_VIEW_SPINNER_WEEK:I = 0xfe

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DATE_VIEW_SPINNER_YEAR:I = 0xff

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETE_ALL_DATA_BUTTON:I = 0x22

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETE_APP_DATA_BUTTON:I = 0x4f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETE_CATEGORY_DATA_BUTTON:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETE_MENU_BUTTON:I = 0xfa

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETE_THIS_DATA_BUTTON:I = 0x32

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_CONFIRMATION_CANCEL_BUTTON:I = 0x66

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_CONFIRMATION_CONTAINER:I = 0x64

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_CONFIRMATION_DELETE_BUTTON:I = 0x67

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_CONFIRMATION_GO_BACK_BUTTON:I = 0x65

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_CONFIRMATION_REMOVE_APP_PERMISSIONS_BUTTON:I = 0x68

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_ERROR_CLOSE_BUTTON:I = 0x6d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_ERROR_CONTAINER:I = 0x6c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_ERROR_TRY_AGAIN_BUTTON:I = 0x6e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_IN_PROGRESS_CONTAINER:I = 0x69

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_SUCCESS_CONTAINER:I = 0x6a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_SUCCESS_DONE_BUTTON:I = 0x6b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_ALL_DATA_BUTTON:I = 0x61

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_CANCEL_BUTTON:I = 0x62

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_CONTAINER:I = 0x5d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_24_HOURS_BUTTON:I = 0x5e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_30_DAYS_BUTTON:I = 0x60

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_LAST_7_DAYS_BUTTON:I = 0x5f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DELETION_DIALOG_TIME_RANGE_NEXT_BUTTON:I = 0x63

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DENIED_APPS_BANNER:I = 0x16

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DENIED_APPS_DIALOG_CONTAINER:I = 0x18

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DENIED_APPS_DIALOG_GOT_IT_BUTTON:I = 0x19

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DENIED_APPS_SEE_DETAILS_BUTTON:I = 0x17

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DEVICES_BUTTON:I = 0x152

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_CONTAINER:I = 0xc0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_NEGATIVE_BUTTON:I = 0xc2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISABLE_EXERCISE_PERMISSION_DIALOG_POSITIVE_BUTTON:I = 0xc1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_CANCEL_BUTTON:I = 0x56

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_CONTAINER:I = 0x55

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_DELETE_CHECKBOX:I = 0x120

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_ALL_APPS_DIALOG_REMOVE_ALL_BUTTON:I = 0x57

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_APP_DIALOG_CANCEL_BUTTON:I = 0x52

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_APP_DIALOG_CONFIRM_BUTTON:I = 0x53

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_APP_DIALOG_CONTAINER:I = 0x51

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__DISCONNECT_APP_DIALOG_DELETE_CHECKBOX:I = 0x54

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EDIT_SOURCE_LIST_BUTTON:I = 0xa0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ELEMENT_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_CONTAINER:I = 0xbd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_NEGATIVE_BUTTON:I = 0xbf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENABLE_EXERCISE_PERMISSION_DIALOG_POSITIVE_BUTTON:I = 0xbe

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTER_DELETION_STATE_MENU_BUTTON:I = 0xf8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTER_EMPTY_STATE_HIDE_SYSTEM_MENU:I = 0x145

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTER_EMPTY_STATE_SHOW_SYSTEM_MENU:I = 0x144

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTER_EXISTING_APPS_STATE_HIDE_SYSTEM_MENU:I = 0x147

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTER_EXISTING_APPS_STATE_SHOW_SYSTEM_MENU:I = 0x146

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTRY_BUTTON_NO_CHECKBOX:I = 0xfc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ENTRY_BUTTON_WITH_CHECKBOX:I = 0xfb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ERROR_PAGE_STATE:I = 0x97

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_PERFORMANCE_GOAL_ENTRY_VIEW:I = 0xd0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTES_BUTTON:I = 0xb0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTES_DIALOG_ALLOW_ALL_BUTTON:I = 0xb1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTES_DIALOG_ASK_BUTTON:I = 0xb2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTES_DIALOG_CONTAINER:I = 0xb4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTES_DIALOG_DENY_BUTTON:I = 0xb3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_ALLOW_BUTTON:I = 0x7e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_ALWAYS_ALLOW_BUTTON:I = 0xc3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_CONTAINER:I = 0x7b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_DONT_ALLOW_BUTTON:I = 0x7f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_INFORMATION_BUTTON:I = 0x7c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_DIALOG_ROUTE_VIEW:I = 0x7d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_EDUCATION_DIALOG_BACK_BUTTON:I = 0x81

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_ROUTE_EDUCATION_DIALOG_CONTAINER:I = 0x80

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_SESSION_ENTRY_BUTTON:I = 0x35

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_SESSION_ENTRY_DETAILS_VIEW:I = 0x77

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXERCISE_SESSION_MAP_VIEW:I = 0xba

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXIT_DELETION_STATE_MENU_BUTTON:I = 0xf9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPANDABLE_PREFERENCE:I = 0x153

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_CONTROL_SWITCH_OFF:I = 0xea

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_CONTROL_SWITCH_ON:I = 0xe9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_DATA_BUTTON:I = 0x20

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_DESTINATION_BACK_BUTTON:I = 0xdc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_DESTINATION_DOCUMENT_PROVIDER_BUTTON:I = 0xde

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_DESTINATION_NEXT_BUTTON:I = 0xdd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_ERROR_BANNER:I = 0xe5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_ERROR_BANNER_BUTTON:I = 0xee

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_FREQUENCY_BACK_BUTTON:I = 0xda

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_FREQUENCY_DAILY_BUTTON:I = 0xd7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_FREQUENCY_MONTHLY_BUTTON:I = 0xd9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_FREQUENCY_NEXT_BUTTON:I = 0xdb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_FREQUENCY_WEEKLY_BUTTON:I = 0xd8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_DAILY:I = 0xeb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_MONTHLY:I = 0xed

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__EXPORT_SETTINGS_FREQUENCY_WEEKLY:I = 0xec

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FAHRENHEIT_BUTTON:I = 0x49

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FEET_AND_INCHES_BUTTON:I = 0x40

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_ALLOW_ALL_BUTTON:I = 0x138

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_BACK_BUTTON:I = 0x136

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_DONE_BUTTON:I = 0x137

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_LEARN_MORE_LINK:I = 0x13a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_PERMISSION_BUTTON:I = 0x139

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_APP_ONBOARDING_PRIVACY_POLICY_LINK:I = 0x13b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FITNESS_PERMISSIONS_BUTTON:I = 0x117

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FORMATTED_SECTION_CONTENT_VIEW:I = 0xcf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__FORMATTED_SECTION_TITLE_VIEW:I = 0xc5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__HELP_AND_FEEDBACK_BUTTON:I = 0xe

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__HISTORY_READ_BUTTON:I = 0xcd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__HOME_SCREEN_FOOTER:I = 0x14c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__HOME_SCREEN_FOOTER_LINK:I = 0x14d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_CONFIRMATION_CANCEL_BUTTON:I = 0xe2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_CONFIRMATION_CONTAINER:I = 0xe4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_CONFIRMATION_DONE_BUTTON:I = 0xe3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_GENERAL_ERROR_BANNER:I = 0xe6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_GENERAL_ERROR_BANNER_BUTTON:I = 0xef

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIAGLOG_CONTAINER:I = 0x125

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIALOG_CANCEL_BUTTON:I = 0x127

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_DIALOG_CONFIRM_BUTTON:I = 0x128

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_ACCOUNT_PICKER_RADIO_BUTTON:I = 0x126

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_CANCEL_BUTTON:I = 0xdf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_DOCUMENT_PROVIDER_BUTTON:I = 0xe1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_SOURCE_LOCATION_NEXT_BUTTON:I = 0xe0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_VERSION_MISMATCH_ERROR_BANNER:I = 0xe7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_VERSION_MISMATCH_ERROR_BANNER_BUTTON:I = 0xf0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_WRONG_FILE_ERROR_BANNER:I = 0xe8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__IMPORT_WRONG_FILE_ERROR_BANNER_BUTTON:I = 0xf1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_BUTTON:I = 0xbb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_DELETE_BUTTON:I = 0xc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_DIALOG_CONTAINER:I = 0x12

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_DIALOG_DELETE_BUTTON:I = 0x15

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_DIALOG_GO_BACK_BUTTON:I = 0x14

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__INACTIVE_APP_DIALOG_REMOVE_PERMISSIONS_BUTTON:I = 0x13

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__KELVIN_BUTTON:I = 0x4a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__KILOGRAMS_BUTTON:I = 0x41

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__KILOJOULES_BUTTON:I = 0x47

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__KILOMETERS_BUTTON:I = 0x44

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__LOADING_PAGE_STATE:I = 0x96

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__LOCK_SCREEN_BANNER:I = 0x11a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__LOCK_SCREEN_BANNER_BUTTON:I = 0x11b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__LOCK_SCREEN_BANNER_DISMISS_BUTTON:I = 0x11c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MANAGE_DATA_BUTTON:I = 0x99

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MANAGE_PERMISSIONS_FLOATING_BUTTON:I = 0x8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MATCHMAKING_SCREEN_FOOTER:I = 0x156

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MATCHMAKING_SCREEN_FOOTER_LINK:I = 0x157

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MATCHMAKING_SCREEN_HEADER:I = 0x154

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MATCHMAKING_SCREEN_HEADER_ICON_VIEW:I = 0x155

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MEDICAL_PERMISSIONS_BUTTON:I = 0x118

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MEDICAL_RECORDS_HEADER:I = 0x150

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MEDICAL_RECORDS_HEADER_LINK:I = 0x151

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_APP_UPDATE_APP_BUTTON:I = 0xad

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_APP_UPDATE_BANNER:I = 0x94

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_APP_UPDATE_BUTTON:I = 0x95

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_APP_UPDATE_DISMISS_BUTTON:I = 0xb5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_APP_UPDATE_LEARN_MORE_BUTTON:I = 0xae

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_DONE_DIALOG_BUTTON:I = 0x8a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_DONE_DIALOG_CONTAINER:I = 0x89

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_IN_PROGRESS_DIALOG_BUTTON:I = 0x8c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_IN_PROGRESS_DIALOG_CONTAINER:I = 0x8b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_NOT_COMPLETE_DIALOG_BUTTON:I = 0x91

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_NOT_COMPLETE_DIALOG_CONTAINER:I = 0x90

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_PAUSED_CANCEL_BUTTON:I = 0xb9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_PAUSED_CONTINUE_BUTTON:I = 0xb8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_PENDING_DIALOG_CANCEL_BUTTON:I = 0x8e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_PENDING_DIALOG_CONTAINER:I = 0x8d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_PENDING_DIALOG_CONTINUE_BUTTON:I = 0x8f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_RESUME_BANNER:I = 0x92

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_RESUME_BANNER_BUTTON:I = 0x93

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_UPDATE_NEEDED_CANCEL_BUTTON:I = 0x86

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MIGRATION_UPDATE_NEEDED_UPDATE_BUTTON:I = 0x85

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MILES_BUTTON:I = 0x45

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MORE_ABOUT_HEALTH_CONNECT_BUTTON:I = 0x13c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MOVE_APP_SOURCE_DOWN_MENU_BUTTON:I = 0x122

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__MOVE_APP_SOURCE_UP_MENU_BUTTON:I = 0x123

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NATIVE_STEPS_BANNER:I = 0x141

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NATIVE_STEPS_BANNER_DISMISS_BUTTON:I = 0x142

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NATIVE_STEPS_BANNER_REVIEW_BUTTON:I = 0x143

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NEXT_DAY_BUTTON:I = 0x36

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NOT_CONNECTED_APP_BUTTON:I = 0xb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NOT_CONNECTED_APP_HOME_SCREEN_BUTTON:I = 0x149

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NO_APPS_AVAILABLE_HEADER:I = 0x14e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__NO_APPS_AVAILABLE_LINK:I = 0x14f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_APP_BUTTON:I = 0x134

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_COMPLETED_BUTTON:I = 0x6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_CONNECTED_APP_BUTTON:I = 0x13d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_DONE_BUTTON:I = 0x135

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_GO_BACK_BUTTON:I = 0x7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONBOARDING_MESSAGE_WITH_PHR:I = 0x114

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONE_APP_CONNECTED_BANNER:I = 0x12d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONE_APP_CONNECTED_BANNER_DISMISS_BUTTON:I = 0x12e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ONE_APP_CONNECTED_BANNER_SET_UP_BUTTON:I = 0x12f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__OPEN_APP_SOURCE_MENU_BUTTON:I = 0x121

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_SWITCH:I = 0x5b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_SWITCH_ACTIVE:I = 0x4d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_SWITCH_INACTIVE:I = 0x4e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_TYPE_BUTTON:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_TYPE_BUTTON_NO_CHECKBOX:I = 0xf4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PERMISSION_TYPE_BUTTON_WITH_CHECKBOX:I = 0xf3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PLANNED_EXERCISE_BLOCK_ENTRY_VIEW:I = 0xd2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PLANNED_EXERCISE_SESSION_ENTRY_BUTTON:I = 0xd1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PLANNED_EXERCISE_STEP_ENTRY_VIEW:I = 0xd3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__POTENTIAL_PRIORITY_APP_BUTTON:I = 0xa1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__POUNDS_BUTTON:I = 0x42

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PRETTY_FHIR_GROUP_CONTAINER:I = 0x140

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PRETTY_FHIR_HEADER_CONTAINER:I = 0x13f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PRETTY_FHIR_VIEW_SOURCE_DATA_BUTTON:I = 0x13e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PREVIOUS_DAY_BUTTON:I = 0x37

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__PRIVACY_POLICY_LINK:I = 0x50

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__RAW_FHIR_RESOURCE:I = 0x11d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__RECENT_ACCESS_BUTTON:I = 0x14b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__RECENT_ACCESS_ENTRY:I = 0x4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REMOVE_ALL_APPS_PERMISSIONS_BUTTON:I = 0xd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REMOVE_ALL_PERMISSIONS_BUTTON:I = 0x119

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REMOVE_APP_SOURCE_BUTTON:I = 0xa3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REMOVE_APP_SOURCE_MENU_BUTTON:I = 0x124

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REORDER_APP_SOURCE_BUTTON:I = 0xa2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REQUEST_PERMISSIONS_HEADER:I = 0x129

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__RESTORE_DATA_BUTTON:I = 0xd6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__REVERSE_SESSION_DETAIL_ENTRY_VIEW:I = 0xc4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SCHEDULED_EXPORT_BUTTON:I = 0xd5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEARCH_BUTTON:I = 0x9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_ALL_CATEGORIES_BUTTON:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_ALL_COMPATIBLE_APPS_BUTTON:I = 0x10

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_ALL_CONNECTED_APPS_HOME_SCREEN_BUTTON:I = 0x14a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_ALL_ENTRIES_BUTTON:I = 0x31

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_ALL_RECENT_ACCESS_BUTTON:I = 0x3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_APP_DATA_BUTTON:I = 0x100

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER:I = 0x111

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER_APP_STORE_BUTTON:I = 0x113

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEE_COMPATIBLE_APPS_BANNER_DISMISS_BUTTON:I = 0x112

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SELECT_ALL_BUTTON:I = 0xf5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SELECT_DATE_BUTTON:I = 0x38

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SEND_FEEDBACK_BUTTON:I = 0xbc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SESSION_DETAIL_ENTRY_VIEW:I = 0x79

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SESSION_DETAIL_HEADER_VIEW:I = 0x7a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SET_APP_PRIORITY_BUTTON:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SET_APP_PRIORITY_DIALOG_CANCEL_BUTTON:I = 0x83

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SET_APP_PRIORITY_DIALOG_CONTAINER:I = 0x82

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SET_APP_PRIORITY_DIALOG_SAVE_BUTTON:I = 0x84

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SET_UNITS_BUTTON:I = 0x9b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SLEEP_SESSION_ENTRY_BUTTON:I = 0x76

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SLEEP_SESSION_ENTRY_DETAILS_VIEW:I = 0x78

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__START_USING_HC_BANNER:I = 0x10b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__START_USING_HC_BANNER_DISMISS_BUTTON:I = 0x10c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__START_USING_HC_BANNER_SET_UP_BUTTON:I = 0x10d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__STONES_BUTTON:I = 0x43

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__SUCCESS_DELETION_DIALOG_SEE_CONNECTED_APPS_BUTTON:I = 0xf6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__TOOLBAR_HELP_BUTTON:I = 0x6f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__TOOLBAR_OPEN_SOURCE_LICENSE_BUTTON:I = 0x72

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__TOOLBAR_SETTINGS_BUTTON:I = 0x71

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_BANNER:I = 0x101

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_BANNER_BUTTON:I = 0x102

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_BUTTON:I = 0x10a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_DIALOG:I = 0x104

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_DIALOG_NEGATIVE_BUTTON:I = 0x106

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_DIALOG_NEUTRAL_BUTTON:I = 0x107

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_DIALOG_POSITIVE_BUTTON:I = 0x105

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_HEALTH_PREFERENCE:I = 0x103

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_SWITCH_ACTIVE_PREFERENCE:I = 0x108

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__UNKNOWN_SWITCH_INACTIVE_PREFERENCE:I = 0x109

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__WITH_DATA_PAGE_STATE:I = 0x98

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ZERO_APPS_CONNECTED_BANNER:I = 0x12a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ZERO_APPS_CONNECTED_BANNER_DISMISS_BUTTON:I = 0x12b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__ELEMENT__ZERO_APPS_CONNECTED_BANNER_SET_UP_BUTTON:I = 0x12c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ADDITIONAL_ACCESS_PAGE:I = 0x1e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ADD_AN_APP_PAGE:I = 0x1c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ALL_CATEGORIES_PAGE:I = 0xf

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ALL_DATA_PAGE:I = 0x29

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ALL_MEDICAL_DATA_PAGE:I = 0x2e

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ALMOST_DONE_PAGE:I = 0x3a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__APP_ACCESS_PAGE:I = 0xd

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__APP_DATA_PAGE:I = 0x2c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__APP_ENTRIES_PAGE:I = 0x2d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__APP_PERMISSIONS_EMPTY_STATE_PAGE:I = 0x5

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__APP_PERMISSIONS_PAGE:I = 0x4

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__AUTO_DELETE_PAGE:I = 0x8

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__BACKUP_AND_RESTORE_PAGE:I = 0x24

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__CATEGORIES_PAGE:I = 0x7

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__COMBINED_ALL_DATA_PAGE:I = 0x3d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__COMBINED_APP_ACCESS_PAGE:I = 0x33

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__CONNECT_ONE_APP_ONBOARDING_PAGE:I = 0x39

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__CONNECT_TWO_APPS_ONBOARDING_PAGE:I = 0x38

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__DATA_ACCESS_PAGE:I = 0xa

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__DATA_ENTRIES_PAGE:I = 0xb

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__DATA_RESTORE_IN_PROGRESS_PAGE:I = 0x1d

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__DATA_SOURCES_PAGE:I = 0x1b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ENTRY_DETAILS_PAGE:I = 0xc

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__EXPORT_DESTINATION_PAGE:I = 0x26

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__EXPORT_FREQUENCY_PAGE:I = 0x25

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__EXPORT_SETTINGS_PAGE:I = 0x27

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__FITNESS_APP_ONBOARDING_PAGE:I = 0x3b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__HELP_AND_FEEDBACK_PAGE:I = 0x6

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__HOME_PAGE:I = 0x1

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__IMPORT_SOURCE_LOCATION_PAGE:I = 0x28

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MANAGE_DATA_PAGE:I = 0x1a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MANAGE_PERMISSIONS_PAGE:I = 0x13

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MATCHMAKING_PAGE:I = 0x41

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MEDICAL_APP_ACCESS_PAGE:I = 0x34

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MIGRATION_APP_UPDATE_NEEDED_PAGE:I = 0x16

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MIGRATION_IN_PROGRESS_PAGE:I = 0x15

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MIGRATION_MODULE_UPDATE_NEEDED_PAGE:I = 0x17

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__MIGRATION_PAUSED_PAGE:I = 0x19

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__NEW_HOME_PAGE:I = 0x40

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__ONBOARDING_PAGE:I = 0x2

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__PAGE_UNKNOWN:I = 0x0

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__PERMISSION_TYPES_PAGE:I = 0x9

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__PRETTY_FHIR_PAGE:I = 0x3c

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__RAW_FHIR_PAGE:I = 0x31

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__RECENT_ACCESS_PAGE:I = 0x3

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_BACKGROUND_READ_PERMISSION_PAGE:I = 0x22

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_COMBINED_ADDITIONAL_PERMISSIONS_PAGE:I = 0x21

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_HISTORY_READ_PERMISSION_PAGE:I = 0x23

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_MEDICAL_PERMISSIONS_PAGE:I = 0x32

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_PERMISSIONS_PAGE:I = 0x10

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__REQUEST_WRITE_MEDICAL_PERMISSION_PAGE:I = 0x37

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__SEARCH_APPS_PAGE:I = 0x20

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__SETTINGS_MANAGE_APP_PERMISSIONS_PAGE:I = 0x1f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__SETTINGS_MANAGE_COMBINED_APP_PERMISSIONS_PAGE:I = 0x35

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__SETTINGS_MANAGE_MEDICAL_APP_PERMISSIONS_PAGE:I = 0x36

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__SETTINGS_MANAGE_PERMISSIONS_PAGE:I = 0x14

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__TAB_ACCESS_PAGE:I = 0x2b

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__TAB_ENTRIES_PAGE:I = 0x2a

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__TAB_MEDICAL_ACCESS_PAGE:I = 0x30

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__TAB_MEDICAL_ENTRIES_PAGE:I = 0x2f

.field public static final blacklist HEALTH_CONNECT_UI_INTERACTION__PAGE__UNITS_PAGE:I = 0xe

.field public static final blacklist HEALTH_CONNECT_USAGE_STATS:I = 0x269


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist write(II)V
    .registers 5
    .param p1, "code"    # I
    .param p2, "arg1"    # I

    .line 1964
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1965
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1966
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1968
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1969
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1970
    return-void
.end method

.method public blacklist write(III)V
    .registers 6
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I

    .line 1973
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1974
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1975
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1976
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1978
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1979
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1980
    return-void
.end method

.method public blacklist write(IIII)V
    .registers 7
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I

    .line 2006
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2007
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2008
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2009
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2010
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2012
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2013
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2014
    return-void
.end method

.method public blacklist write(IIIII)V
    .registers 8
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I

    .line 2017
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2018
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2019
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2020
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2021
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2022
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2024
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2025
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2026
    return-void
.end method

.method public blacklist write(IIIIII)V
    .registers 9
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I

    .line 2029
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2030
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2031
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2032
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2033
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2034
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2035
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2037
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2038
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2039
    return-void
.end method

.method public blacklist write(IIIIJIIILjava/lang/String;)V
    .registers 13
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # J
    .param p7, "arg5"    # I
    .param p8, "arg6"    # I
    .param p9, "arg7"    # I
    .param p10, "arg8"    # Ljava/lang/String;

    .line 2042
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2043
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2044
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2045
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2046
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2047
    invoke-virtual {v0, p5, p6}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2048
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2049
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2050
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2051
    invoke-virtual {v0, p10}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2053
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2054
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2055
    return-void
.end method

.method public blacklist write(IIIIJLjava/lang/String;IIIIII)V
    .registers 30
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # J
    .param p7, "arg5"    # Ljava/lang/String;
    .param p8, "arg6"    # I
    .param p9, "arg7"    # I
    .param p10, "arg8"    # I
    .param p11, "arg9"    # I
    .param p12, "arg10"    # I
    .param p13, "arg11"    # I

    .line 2060
    move/from16 v0, p1

    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v1

    .line 2061
    .local v1, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2062
    const/4 v2, 0x1

    const/16 v3, 0x283

    if-ne v3, v0, :cond_13

    .line 2063
    const/16 v4, 0x9

    invoke-virtual {v1, v4, v2}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2066
    :cond_13
    move/from16 v4, p2

    invoke-virtual {v1, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2067
    move/from16 v5, p3

    invoke-virtual {v1, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2068
    move/from16 v6, p4

    invoke-virtual {v1, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2069
    move-wide/from16 v7, p5

    invoke-virtual {v1, v7, v8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2070
    move-object/from16 v9, p7

    invoke-virtual {v1, v9}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2071
    move/from16 v10, p8

    invoke-virtual {v1, v10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2072
    const/16 v11, 0xd

    if-ne v3, v0, :cond_38

    .line 2073
    invoke-virtual {v1, v11, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2075
    :cond_38
    move/from16 v12, p9

    invoke-virtual {v1, v12}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2076
    if-ne v3, v0, :cond_42

    .line 2077
    invoke-virtual {v1, v11, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2079
    :cond_42
    move/from16 v13, p10

    invoke-virtual {v1, v13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2080
    if-ne v3, v0, :cond_4c

    .line 2081
    invoke-virtual {v1, v11, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2083
    :cond_4c
    move/from16 v14, p11

    invoke-virtual {v1, v14}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2084
    if-ne v3, v0, :cond_56

    .line 2085
    invoke-virtual {v1, v11, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2087
    :cond_56
    move/from16 v15, p12

    invoke-virtual {v1, v15}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2088
    if-ne v3, v0, :cond_60

    .line 2089
    invoke-virtual {v1, v11, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2091
    :cond_60
    move/from16 v2, p13

    invoke-virtual {v1, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2092
    if-ne v3, v0, :cond_6b

    .line 2093
    const/4 v3, 0x1

    invoke-virtual {v1, v11, v3}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2096
    :cond_6b
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2097
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v3

    invoke-static {v3}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2098
    return-void
.end method

.method public blacklist write(IIILjava/lang/String;I)V
    .registers 10
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # Ljava/lang/String;
    .param p5, "arg4"    # I

    .line 2103
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2104
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2105
    const/4 v1, 0x1

    const/16 v2, 0x3d4

    if-ne v2, p1, :cond_11

    .line 2106
    const/16 v3, 0x9

    invoke-virtual {v0, v3, v1}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2109
    :cond_11
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2110
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2111
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2112
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2113
    if-ne v2, p1, :cond_24

    .line 2114
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2117
    :cond_24
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2118
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2119
    return-void
.end method

.method public blacklist write(IIIZ)V
    .registers 7
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # Z

    .line 1983
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1984
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1985
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1986
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1987
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1989
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1990
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1991
    return-void
.end method

.method public blacklist write(IIIZI)V
    .registers 8
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "arg3"    # Z
    .param p5, "arg4"    # I

    .line 1994
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1995
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1996
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1997
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1998
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1999
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2001
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2002
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2003
    return-void
.end method

.method public blacklist write(IILjava/lang/String;I)V
    .registers 8
    .param p1, "code"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # Ljava/lang/String;
    .param p4, "arg3"    # I

    .line 2124
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2125
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2126
    const/16 v1, 0x28e

    if-ne v1, p1, :cond_11

    .line 2127
    const/16 v1, 0x9

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2130
    :cond_11
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2131
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2132
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2134
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2135
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2136
    return-void
.end method

.method public blacklist write(IJ)V
    .registers 6
    .param p1, "code"    # I
    .param p2, "arg1"    # J

    .line 2139
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2140
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2141
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2143
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2144
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2145
    return-void
.end method

.method public blacklist write(IJJJJJ)V
    .registers 14
    .param p1, "code"    # I
    .param p2, "arg1"    # J
    .param p4, "arg2"    # J
    .param p6, "arg3"    # J
    .param p8, "arg4"    # J
    .param p10, "arg5"    # J

    .line 2148
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2149
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2150
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2151
    invoke-virtual {v0, p4, p5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2152
    invoke-virtual {v0, p6, p7}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2153
    invoke-virtual {v0, p8, p9}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2154
    invoke-virtual {v0, p10, p11}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2156
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2157
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2158
    return-void
.end method

.method public blacklist write(ILjava/lang/String;II)V
    .registers 9
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I

    .line 2185
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2186
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2187
    const/4 v1, 0x1

    const/16 v2, 0x485

    if-ne v2, p1, :cond_11

    .line 2188
    const/16 v3, 0x9

    invoke-virtual {v0, v3, v1}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2191
    :cond_11
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2192
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2193
    if-ne v2, p1, :cond_1e

    .line 2194
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2196
    :cond_1e
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2198
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2199
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2200
    return-void
.end method

.method public blacklist write(ILjava/lang/String;IJ)V
    .registers 8
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J

    .line 2203
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2204
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2205
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2206
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2207
    invoke-virtual {v0, p4, p5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2209
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2210
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2211
    return-void
.end method

.method public blacklist write(ILjava/lang/String;IJI)V
    .registers 9
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .param p6, "arg4"    # I

    .line 2214
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2215
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2216
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2217
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2218
    invoke-virtual {v0, p4, p5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 2219
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2221
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2222
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2223
    return-void
.end method

.method public blacklist write(ILjava/lang/String;IZZZ)V
    .registers 11
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # Z
    .param p5, "arg4"    # Z
    .param p6, "arg5"    # Z

    .line 2163
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2164
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2165
    const/4 v1, 0x1

    const/16 v2, 0x488

    if-ne v2, p1, :cond_11

    .line 2166
    const/16 v3, 0x9

    invoke-virtual {v0, v3, v1}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2169
    :cond_11
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2170
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2171
    if-ne v2, p1, :cond_1e

    .line 2172
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2174
    :cond_1e
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 2175
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 2176
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 2178
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2179
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2180
    return-void
.end method

.method public blacklist write(ILjava/lang/String;Ljava/lang/String;II)V
    .registers 10
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # Ljava/lang/String;
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I

    .line 2228
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2229
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2230
    const/4 v1, 0x1

    const/16 v2, 0x3d9

    if-ne v2, p1, :cond_11

    .line 2231
    const/16 v3, 0x9

    invoke-virtual {v0, v3, v1}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 2234
    :cond_11
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2235
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2236
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2237
    if-ne v2, p1, :cond_21

    .line 2238
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 2240
    :cond_21
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2242
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2243
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2244
    return-void
.end method

.method public blacklist write(ILjava/lang/String;[Ljava/lang/String;)V
    .registers 6
    .param p1, "code"    # I
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # [Ljava/lang/String;

    .line 2249
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2250
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2251
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2252
    if-nez p3, :cond_10

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    goto :goto_11

    :cond_10
    move-object v1, p3

    :goto_11
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeStringArray([Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 2254
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2255
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2256
    return-void
.end method

.method public blacklist write(IZ)V
    .registers 5
    .param p1, "code"    # I
    .param p2, "arg1"    # Z

    .line 1955
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1956
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1957
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1959
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1960
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1961
    return-void
.end method

.method public blacklist write(I[I[IIIIII)V
    .registers 12
    .param p1, "code"    # I
    .param p2, "arg1"    # [I
    .param p3, "arg2"    # [I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I
    .param p7, "arg6"    # I
    .param p8, "arg7"    # I

    .line 2261
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2262
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2263
    const/4 v1, 0x0

    if-nez p2, :cond_d

    new-array v2, v1, [I

    goto :goto_e

    :cond_d
    move-object v2, p2

    :goto_e
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2264
    if-nez p3, :cond_16

    new-array v1, v1, [I

    goto :goto_17

    :cond_16
    move-object v1, p3

    :goto_17
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2265
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2266
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2267
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2268
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2269
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2271
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2272
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2273
    return-void
.end method

.method public blacklist write(I[I[I[I[II)V
    .registers 10
    .param p1, "code"    # I
    .param p2, "arg1"    # [I
    .param p3, "arg2"    # [I
    .param p4, "arg3"    # [I
    .param p5, "arg4"    # [I
    .param p6, "arg5"    # I

    .line 2278
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 2279
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 2280
    const/4 v1, 0x0

    if-nez p2, :cond_d

    new-array v2, v1, [I

    goto :goto_e

    :cond_d
    move-object v2, p2

    :goto_e
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2281
    if-nez p3, :cond_16

    new-array v2, v1, [I

    goto :goto_17

    :cond_16
    move-object v2, p3

    :goto_17
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2282
    if-nez p4, :cond_1f

    new-array v2, v1, [I

    goto :goto_20

    :cond_1f
    move-object v2, p4

    :goto_20
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2283
    if-nez p5, :cond_28

    new-array v1, v1, [I

    goto :goto_29

    :cond_28
    move-object v1, p5

    :goto_29
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 2284
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 2286
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 2287
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 2288
    return-void
.end method
