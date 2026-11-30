.class public final Landroid/health/connect/datatypes/SymptomRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "SymptomRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2c
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/SymptomRecord$SymptomType;,
        Landroid/health/connect/datatypes/SymptomRecord$Builder;,
        Landroid/health/connect/datatypes/SymptomRecord$SymptomRecordTemporalType;,
        Landroid/health/connect/datatypes/SymptomRecord$SymptomSeverity;
    }
.end annotation


# static fields
.field public static final whitelist RECORD_TEMPORAL_TYPE_INSTANT:I = 0x0

.field public static final whitelist RECORD_TEMPORAL_TYPE_INTERVAL:I = 0x1

.field public static final whitelist RECORD_TEMPORAL_TYPE_LOCAL_DATE:I = 0x2

.field public static final whitelist SEVERITY_MILD:I = 0x1

.field public static final whitelist SEVERITY_MODERATE:I = 0x2

.field public static final whitelist SEVERITY_SEVERE:I = 0x3

.field public static final whitelist SEVERITY_UNSPECIFIED:I = 0x0

.field public static final whitelist SYMPTOM_TYPE_ABDOMINAL_PAIN:I = 0x1

.field public static final whitelist SYMPTOM_TYPE_ACNE:I = 0x2

.field public static final whitelist SYMPTOM_TYPE_BACK_PAIN:I = 0x3

.field public static final whitelist SYMPTOM_TYPE_BLOATING:I = 0x4

.field public static final whitelist SYMPTOM_TYPE_BRAIN_FOG:I = 0x5

.field public static final whitelist SYMPTOM_TYPE_BREAST_TENDERNESS:I = 0x6

.field public static final whitelist SYMPTOM_TYPE_BRITTLE_NAILS:I = 0x7

.field public static final whitelist SYMPTOM_TYPE_BURNING_MOUTH:I = 0x8

.field public static final whitelist SYMPTOM_TYPE_CHEST_PAIN:I = 0x9

.field public static final whitelist SYMPTOM_TYPE_CHEST_TIGHTNESS:I = 0xa

.field public static final whitelist SYMPTOM_TYPE_CHILLS:I = 0xb

.field public static final whitelist SYMPTOM_TYPE_CONSTIPATION:I = 0xc

.field public static final whitelist SYMPTOM_TYPE_COUGH:I = 0xd

.field public static final whitelist SYMPTOM_TYPE_CRAMPS:I = 0xe

.field public static final whitelist SYMPTOM_TYPE_CRAVINGS:I = 0xf

.field public static final whitelist SYMPTOM_TYPE_DEHYDRATION:I = 0x10

.field public static final whitelist SYMPTOM_TYPE_DIARRHEA:I = 0x11

.field public static final whitelist SYMPTOM_TYPE_DIFFICULTY_SWALLOWING:I = 0x12

.field public static final whitelist SYMPTOM_TYPE_DIZZINESS:I = 0x13

.field public static final whitelist SYMPTOM_TYPE_DRY_SKIN:I = 0x14

.field public static final whitelist SYMPTOM_TYPE_EARACHES:I = 0x15

.field public static final whitelist SYMPTOM_TYPE_FATIGUE:I = 0x16

.field public static final whitelist SYMPTOM_TYPE_FEVER:I = 0x17

.field public static final whitelist SYMPTOM_TYPE_GENERALIZED_BODY_ACHE:I = 0x18

.field public static final whitelist SYMPTOM_TYPE_HAIR_LOSS:I = 0x19

.field public static final whitelist SYMPTOM_TYPE_HEADACHE:I = 0x1a

.field public static final whitelist SYMPTOM_TYPE_HEARTBURN:I = 0x1b

.field public static final whitelist SYMPTOM_TYPE_HEART_PALPITATIONS:I = 0x1c

.field public static final whitelist SYMPTOM_TYPE_HOT_FLASHES:I = 0x1d

.field public static final whitelist SYMPTOM_TYPE_INSOMNIA:I = 0x1e

.field public static final whitelist SYMPTOM_TYPE_JOINT_PAIN:I = 0x1f

.field public static final whitelist SYMPTOM_TYPE_JOINT_STIFFNESS:I = 0x20

.field public static final whitelist SYMPTOM_TYPE_LOSS_OF_APPETITE:I = 0x21

.field public static final whitelist SYMPTOM_TYPE_LOSS_OF_CONSCIOUSNESS:I = 0x22

.field public static final whitelist SYMPTOM_TYPE_LOWER_BACK_PAIN:I = 0x23

.field public static final whitelist SYMPTOM_TYPE_MEMORY_LAPSE:I = 0x24

.field public static final whitelist SYMPTOM_TYPE_MOOD_CHANGE:I = 0x25

.field public static final whitelist SYMPTOM_TYPE_MUSCLE_PAIN:I = 0x26

.field public static final whitelist SYMPTOM_TYPE_NAUSEA:I = 0x27

.field public static final whitelist SYMPTOM_TYPE_NIGHT_SWEATS:I = 0x28

.field public static final whitelist SYMPTOM_TYPE_PELVIC_PAIN:I = 0x29

.field public static final whitelist SYMPTOM_TYPE_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT:I = 0x2a

.field public static final whitelist SYMPTOM_TYPE_REDUCED_CAPACITY_FOR_EXERCISE:I = 0x2b

.field public static final whitelist SYMPTOM_TYPE_RUNNY_NOSE:I = 0x2c

.field public static final whitelist SYMPTOM_TYPE_SHORTNESS_OF_BREATH:I = 0x2d

.field public static final whitelist SYMPTOM_TYPE_SKIPPED_HEARTBEAT:I = 0x2e

.field public static final whitelist SYMPTOM_TYPE_SLEEPINESS:I = 0x2f

.field public static final whitelist SYMPTOM_TYPE_SLEEP_CHANGES:I = 0x30

.field public static final whitelist SYMPTOM_TYPE_SNEEZING:I = 0x31

.field public static final whitelist SYMPTOM_TYPE_SNORE:I = 0x32

.field public static final whitelist SYMPTOM_TYPE_SORE_THROAT:I = 0x33

.field public static final whitelist SYMPTOM_TYPE_STOMACH_ACHE:I = 0x34

.field public static final whitelist SYMPTOM_TYPE_STUFFY_NOSE:I = 0x35

.field public static final whitelist SYMPTOM_TYPE_UNEXPLAINED_WEIGHT_CHANGES:I = 0x36

.field public static final whitelist SYMPTOM_TYPE_UNKNOWN:I = 0x0

.field public static final whitelist SYMPTOM_TYPE_VAGINAL_DRYNESS:I = 0x37

.field public static final whitelist SYMPTOM_TYPE_VAGINAL_ITCHINESS:I = 0x38

.field public static final whitelist SYMPTOM_TYPE_VOMITING:I = 0x39

.field public static final whitelist SYMPTOM_TYPE_WATER_RETENTION:I = 0x3a

.field public static final whitelist SYMPTOM_TYPE_WHEEZING:I = 0x3b

.field public static final blacklist VALID_SYMPTOM_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mCount:I

.field private final blacklist mNotes:Ljava/lang/String;

.field private final blacklist mSeverity:I

.field private final blacklist mSymptomType:I

.field private final blacklist mTemporalType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 60

    .line 455
    nop

    .line 457
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 458
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 459
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 460
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 461
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 462
    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 463
    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 464
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 465
    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 466
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 467
    const/16 v0, 0xb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 468
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 469
    const/16 v0, 0xd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 470
    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 471
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 472
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 473
    const/16 v0, 0x11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 474
    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    .line 475
    const/16 v0, 0x13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    .line 476
    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 477
    const/16 v0, 0x15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    .line 478
    const/16 v0, 0x16

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 479
    const/16 v0, 0x17

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    .line 480
    const/16 v0, 0x18

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    .line 481
    const/16 v0, 0x19

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    .line 482
    const/16 v0, 0x1a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    .line 483
    const/16 v0, 0x1b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    .line 484
    const/16 v0, 0x1c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    .line 485
    const/16 v0, 0x1d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    .line 486
    const/16 v0, 0x1e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    .line 487
    const/16 v0, 0x1f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    .line 488
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    .line 489
    const/16 v0, 0x21

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    .line 490
    const/16 v0, 0x22

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    .line 491
    const/16 v0, 0x23

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    .line 492
    const/16 v0, 0x24

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    .line 493
    const/16 v0, 0x25

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    .line 494
    const/16 v0, 0x26

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v38

    .line 495
    const/16 v0, 0x27

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    .line 496
    const/16 v0, 0x28

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    .line 497
    const/16 v0, 0x29

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    .line 498
    const/16 v0, 0x2a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    .line 499
    const/16 v0, 0x2b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    .line 500
    const/16 v0, 0x2c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v44

    .line 501
    const/16 v0, 0x2d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v45

    .line 502
    const/16 v0, 0x2e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v46

    .line 503
    const/16 v0, 0x2f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v47

    .line 504
    const/16 v0, 0x30

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    .line 505
    const/16 v0, 0x31

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    .line 506
    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v50

    .line 507
    const/16 v0, 0x33

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    .line 508
    const/16 v0, 0x34

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v52

    .line 509
    const/16 v0, 0x35

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    .line 510
    const/16 v0, 0x36

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v54

    .line 511
    const/16 v0, 0x37

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    .line 512
    const/16 v0, 0x38

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v56

    .line 513
    const/16 v0, 0x39

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    .line 514
    const/16 v0, 0x3a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v58

    .line 515
    const/16 v0, 0x3b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v59

    filled-new-array/range {v1 .. v59}, [Ljava/lang/Integer;

    move-result-object v0

    .line 456
    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/SymptomRecord;->VALID_SYMPTOM_TYPES:Ljava/util/Set;

    .line 455
    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;IIILjava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/Metadata;Z)V
    .registers 20
    .param p1, "symptomType"    # I
    .param p2, "notes"    # Ljava/lang/String;
    .param p3, "severity"    # I
    .param p4, "count"    # I
    .param p5, "temporalType"    # I
    .param p6, "startTime"    # Ljava/time/Instant;
    .param p7, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p8, "endTime"    # Ljava/time/Instant;
    .param p9, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p10, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p11, "skipValidation"    # Z

    .line 105
    const/4 v7, 0x1

    move-object v0, p0

    move-object v2, p6

    move-object v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v1, p10

    move/from16 v6, p11

    invoke-direct/range {v0 .. v7}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 113
    if-nez p11, :cond_1c

    .line 114
    sget-object v1, Landroid/health/connect/datatypes/SymptomRecord;->VALID_SYMPTOM_TYPES:Ljava/util/Set;

    const-class v2, Landroid/health/connect/datatypes/SymptomRecord$SymptomType;

    .line 115
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 114
    invoke-static {p1, v1, v2}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 117
    :cond_1c
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    .line 118
    iput-object p2, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    .line 119
    iput p3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    .line 120
    iput p4, p0, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    .line 121
    iput p5, p0, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    .line 122
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;IIILjava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/Metadata;ZLandroid/health/connect/datatypes/SymptomRecord-IA;)V
    .registers 13

    invoke-direct/range {p0 .. p11}, Landroid/health/connect/datatypes/SymptomRecord;-><init>(ILjava/lang/String;IIILjava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/Metadata;Z)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 187
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 188
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/SymptomRecord;

    const/4 v2, 0x0

    if-eqz v1, :cond_38

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/SymptomRecord;

    .line 189
    .local v1, "that":Landroid/health/connect/datatypes/SymptomRecord;
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    return v2

    .line 190
    :cond_13
    iget v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    iget v4, v1, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    iget v4, v1, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    iget v4, v1, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    iget v4, v1, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    if-ne v3, v4, :cond_36

    iget-object v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    .line 194
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    goto :goto_37

    :cond_36
    move v0, v2

    .line 190
    :goto_37
    return v0

    .line 188
    .end local v1    # "that":Landroid/health/connect/datatypes/SymptomRecord;
    :cond_38
    return v2
.end method

.method public whitelist getCount()I
    .registers 2

    .line 144
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    return v0
.end method

.method public whitelist getDate()Ljava/time/LocalDate;
    .registers 3

    .line 162
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SymptomRecord;->getTemporalType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_18

    .line 163
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SymptomRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/SymptomRecord;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    return-object v0

    .line 165
    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist getNotes()Ljava/lang/String;
    .registers 2

    .line 133
    iget-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSeverity()I
    .registers 2

    .line 139
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    return v0
.end method

.method public whitelist getSymptomType()I
    .registers 2

    .line 127
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    return v0
.end method

.method public whitelist getTemporalType()I
    .registers 2

    .line 156
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 199
    nop

    .line 200
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 199
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 69
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SymptomRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 3

    .line 172
    new-instance v0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;-><init>()V

    .line 173
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SymptomRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 174
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 175
    iget v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSymptomType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSymptomType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 176
    iget-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    if-eqz v1, :cond_20

    .line 177
    iget-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mNotes:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 179
    :cond_20
    iget v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mSeverity:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSeverity(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 180
    iget v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mCount:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 181
    iget v1, p0, Landroid/health/connect/datatypes/SymptomRecord;->mTemporalType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 182
    return-object v0
.end method
