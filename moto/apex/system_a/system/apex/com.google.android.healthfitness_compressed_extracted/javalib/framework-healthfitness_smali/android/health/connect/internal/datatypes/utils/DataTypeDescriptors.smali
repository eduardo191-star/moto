.class public Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptors;
.super Ljava/lang/Object;
.source "DataTypeDescriptors.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getAllDataTypeDescriptors()Ljava/util/List;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;"
        }
    .end annotation

    .line 380
    const/16 v0, 0x2e

    new-array v1, v0, [Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 381
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 382
    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 383
    const/4 v4, 0x1

    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/ActiveCaloriesBurnedRecord;

    .line 384
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 385
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 386
    const-string v5, "android.permission.health.READ_ACTIVE_CALORIES_BURNED"

    const-string v6, "android.permission.health.WRITE_ACTIVE_CALORIES_BURNED"

    invoke-interface {v2, v4, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 390
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v1, v5

    .line 392
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->activityIntensity()Z

    move-result v2

    const/16 v5, 0x2a

    if-eqz v2, :cond_60

    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isActivityIntensityEnabled()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 393
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 394
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 395
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v7, Landroid/health/connect/datatypes/ActivityIntensityRecord;

    .line 396
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v7, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;

    .line 397
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 399
    const-string v7, "android.permission.health.READ_ACTIVITY_INTENSITY"

    const-string v8, "android.permission.health.WRITE_ACTIVITY_INTENSITY"

    invoke-interface {v2, v5, v7, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 403
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    goto :goto_61

    .line 404
    :cond_60
    const/4 v2, 0x0

    :goto_61
    aput-object v2, v1, v4

    .line 405
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->alcoholConsumption()Z

    move-result v2

    const/4 v7, 0x7

    if-eqz v2, :cond_99

    .line 406
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isAlcoholConsumptionEnabled()Z

    move-result v2

    if-eqz v2, :cond_99

    .line 407
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 408
    const/16 v8, 0x2d

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 409
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    .line 410
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 411
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 413
    const/16 v8, 0x2c

    const-string v9, "android.permission.health.READ_ALCOHOL_CONSUMPTION"

    const-string v10, "android.permission.health.WRITE_ALCOHOL_CONSUMPTION"

    invoke-interface {v2, v8, v9, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 417
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    goto :goto_9a

    .line 418
    :cond_99
    const/4 v2, 0x0

    :goto_9a
    aput-object v2, v1, v3

    .line 419
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 420
    const/16 v8, 0x14

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 421
    const/4 v9, 0x6

    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v10, Landroid/health/connect/datatypes/BasalBodyTemperatureRecord;

    .line 422
    invoke-interface {v2, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v10, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 423
    invoke-interface {v2, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 424
    const/16 v10, 0x21

    const-string v11, "android.permission.health.READ_BASAL_BODY_TEMPERATURE"

    const-string v12, "android.permission.health.WRITE_BASAL_BODY_TEMPERATURE"

    invoke-interface {v2, v10, v11, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 428
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/4 v11, 0x3

    aput-object v2, v1, v11

    .line 429
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 430
    const/16 v12, 0x10

    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 431
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v12, Landroid/health/connect/datatypes/BasalMetabolicRateRecord;

    .line 432
    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v12, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 433
    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 434
    const/16 v12, 0x9

    const-string v13, "android.permission.health.READ_BASAL_METABOLIC_RATE"

    const-string v14, "android.permission.health.WRITE_BASAL_METABOLIC_RATE"

    invoke-interface {v2, v12, v13, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 438
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/4 v13, 0x4

    aput-object v2, v1, v13

    .line 439
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 440
    const/16 v14, 0x19

    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 441
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v15, Landroid/health/connect/datatypes/BloodGlucoseRecord;

    .line 442
    invoke-interface {v2, v15}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v15, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 443
    invoke-interface {v2, v15}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 444
    const/16 v15, 0x1a

    move/from16 v16, v5

    const-string v5, "android.permission.health.READ_BLOOD_GLUCOSE"

    const-string v6, "android.permission.health.WRITE_BLOOD_GLUCOSE"

    invoke-interface {v2, v15, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 448
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v1, v5

    .line 449
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 450
    const/16 v6, 0x17

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 451
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    move/from16 v17, v15

    const-class v15, Landroid/health/connect/datatypes/BloodPressureRecord;

    .line 452
    invoke-interface {v2, v15}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v15, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 453
    invoke-interface {v2, v15}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 454
    const/16 v15, 0x1b

    move/from16 v18, v12

    const-string v12, "android.permission.health.READ_BLOOD_PRESSURE"

    move/from16 v19, v14

    const-string v14, "android.permission.health.WRITE_BLOOD_PRESSURE"

    invoke-interface {v2, v15, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 458
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v9

    .line 459
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 460
    const/16 v12, 0x11

    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 461
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v14, Landroid/health/connect/datatypes/BodyFatRecord;

    .line 462
    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v14, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;

    .line 463
    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 464
    const/16 v14, 0xa

    move/from16 v20, v12

    const-string v12, "android.permission.health.READ_BODY_FAT"

    move/from16 v21, v10

    const-string v10, "android.permission.health.WRITE_BODY_FAT"

    invoke-interface {v2, v14, v12, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 468
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v7

    .line 469
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 470
    const/16 v10, 0x1d

    invoke-interface {v2, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 471
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v12, Landroid/health/connect/datatypes/BodyTemperatureRecord;

    .line 472
    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v12, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 473
    invoke-interface {v2, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 474
    const/16 v12, 0x1c

    move/from16 v22, v14

    const-string v14, "android.permission.health.READ_BODY_TEMPERATURE"

    move/from16 v23, v8

    const-string v8, "android.permission.health.WRITE_BODY_TEMPERATURE"

    invoke-interface {v2, v12, v14, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 478
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x8

    aput-object v2, v1, v8

    .line 479
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 480
    const/16 v14, 0x22

    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 481
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v14, Landroid/health/connect/datatypes/BodyWaterMassRecord;

    .line 482
    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v14, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;

    .line 483
    invoke-interface {v2, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 484
    const/16 v14, 0xb

    move/from16 v24, v12

    const-string v12, "android.permission.health.READ_BODY_WATER_MASS"

    const-string v8, "android.permission.health.WRITE_BODY_WATER_MASS"

    invoke-interface {v2, v14, v12, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 488
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v18

    .line 489
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 490
    const/16 v8, 0x20

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 491
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/BoneMassRecord;

    .line 492
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;

    .line 493
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 494
    const/16 v8, 0xc

    const-string v12, "android.permission.health.READ_BONE_MASS"

    const-string v14, "android.permission.health.WRITE_BONE_MASS"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 498
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v22

    .line 499
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 500
    const/16 v8, 0x13

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 501
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/CervicalMucusRecord;

    .line 502
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 503
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 504
    const/16 v8, 0x12

    const-string v12, "android.permission.health.READ_CERVICAL_MUCUS"

    const-string v14, "android.permission.health.WRITE_CERVICAL_MUCUS"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 508
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0xb

    aput-object v2, v1, v8

    .line 509
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCyclePhasesEnabled()Z

    move-result v2

    if-eqz v2, :cond_25d

    .line 510
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 511
    invoke-interface {v2, v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 512
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    .line 513
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 514
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 516
    const/16 v8, 0x68

    const-string v12, "android.permission.health.READ_MENSTRUAL_CYCLE_PHASE"

    const-string v14, "android.permission.health.WRITE_MENSTRUAL_CYCLE_PHASE"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 520
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    goto :goto_25e

    .line 521
    :cond_25d
    const/4 v2, 0x0

    :goto_25e
    const/16 v8, 0xc

    aput-object v2, v1, v8

    .line 522
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->smoking()Z

    move-result v2

    if-eqz v2, :cond_297

    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isNicotineIntakeEnabled()Z

    move-result v2

    if-eqz v2, :cond_297

    .line 523
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 524
    const/16 v8, 0x2b

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 525
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/NicotineIntakeRecord;

    .line 526
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 527
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 528
    const/16 v8, 0x2b

    const-string v12, "android.permission.health.READ_NICOTINE_INTAKE"

    const-string v14, "android.permission.health.WRITE_NICOTINE_INTAKE"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 532
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    goto :goto_298

    .line 533
    :cond_297
    const/4 v2, 0x0

    :goto_298
    const/16 v8, 0xd

    aput-object v2, v1, v8

    .line 534
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 535
    const/16 v8, 0xc

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 536
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/CyclingPedalingCadenceRecord;

    .line 537
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;

    .line 538
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 539
    const-string v8, "android.permission.health.READ_EXERCISE"

    const-string v12, "android.permission.health.WRITE_EXERCISE"

    invoke-interface {v2, v13, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 543
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0xe

    aput-object v2, v1, v8

    .line 544
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 545
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 546
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/DistanceRecord;

    .line 547
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;

    .line 548
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 549
    const-string v8, "android.permission.health.READ_DISTANCE"

    const-string v12, "android.permission.health.WRITE_DISTANCE"

    invoke-interface {v2, v3, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 553
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0xf

    aput-object v2, v1, v8

    .line 554
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 555
    invoke-interface {v2, v13}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 556
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/ElevationGainedRecord;

    .line 557
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 558
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 559
    const-string v8, "android.permission.health.READ_ELEVATION_GAINED"

    const-string v12, "android.permission.health.WRITE_ELEVATION_GAINED"

    invoke-interface {v2, v11, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 563
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x10

    aput-object v2, v1, v8

    .line 564
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 565
    const/16 v8, 0x25

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 566
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/ExerciseSessionRecord;

    .line 567
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 568
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 569
    const-string v8, "android.permission.health.READ_EXERCISE"

    const-string v12, "android.permission.health.WRITE_EXERCISE"

    invoke-interface {v2, v13, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 573
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v20

    .line 574
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 575
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 576
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/FloorsClimbedRecord;

    .line 577
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;

    .line 578
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 579
    const-string v8, "android.permission.health.READ_FLOORS_CLIMBED"

    const-string v12, "android.permission.health.WRITE_FLOORS_CLIMBED"

    invoke-interface {v2, v5, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 583
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x12

    aput-object v2, v1, v8

    .line 584
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 585
    const/16 v8, 0xb

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 586
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/HeartRateRecord;

    .line 587
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;

    .line 588
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 589
    const-string v8, "android.permission.health.READ_HEART_RATE"

    const-string v12, "android.permission.health.WRITE_HEART_RATE"

    invoke-interface {v2, v10, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 593
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x13

    aput-object v2, v1, v8

    .line 594
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 595
    const/16 v8, 0x23

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 596
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;

    .line 597
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 598
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 600
    const/16 v8, 0x1e

    const-string v12, "android.permission.health.READ_HEART_RATE_VARIABILITY"

    const-string v14, "android.permission.health.WRITE_HEART_RATE_VARIABILITY"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 604
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v23

    .line 605
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 606
    const/16 v8, 0x18

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 607
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/HeightRecord;

    .line 608
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/HeightRecordInternal;

    .line 609
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 610
    const/16 v8, 0xd

    const-string v12, "android.permission.health.READ_HEIGHT"

    const-string v14, "android.permission.health.WRITE_HEIGHT"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 612
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x15

    aput-object v2, v1, v8

    .line 613
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 614
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 615
    invoke-interface {v2, v13}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/HydrationRecord;

    .line 616
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;

    .line 617
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 618
    const-string v8, "android.permission.health.READ_HYDRATION"

    const-string v12, "android.permission.health.WRITE_HYDRATION"

    invoke-interface {v2, v6, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 622
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v8, 0x16

    aput-object v2, v1, v8

    .line 623
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 624
    const/16 v8, 0x24

    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 625
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/datatypes/IntermenstrualBleedingRecord;

    .line 626
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v8, Landroid/health/connect/internal/datatypes/IntermenstrualBleedingRecordInternal;

    .line 627
    invoke-interface {v2, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 628
    const/16 v8, 0x26

    const-string v12, "android.permission.health.READ_INTERMENSTRUAL_BLEEDING"

    const-string v14, "android.permission.health.WRITE_INTERMENSTRUAL_BLEEDING"

    invoke-interface {v2, v8, v12, v14}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 632
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v6

    .line 633
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 634
    invoke-interface {v2, v15}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 635
    invoke-interface {v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/LeanBodyMassRecord;

    .line 636
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 637
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 638
    const/16 v6, 0xf

    const-string v8, "android.permission.health.READ_LEAN_BODY_MASS"

    const-string v12, "android.permission.health.WRITE_LEAN_BODY_MASS"

    invoke-interface {v2, v6, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 642
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x18

    aput-object v2, v1, v6

    .line 643
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 644
    const/16 v6, 0x15

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 645
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/MenstruationFlowRecord;

    .line 646
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 647
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 648
    const-string v6, "android.permission.health.READ_MENSTRUATION"

    const-string v8, "android.permission.health.WRITE_MENSTRUATION"

    move/from16 v12, v23

    invoke-interface {v2, v12, v6, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 652
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v19

    .line 653
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 654
    move/from16 v6, v22

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 655
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/MenstruationPeriodRecord;

    .line 656
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;

    .line 657
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 658
    const-string v6, "android.permission.health.READ_MENSTRUATION"

    const-string v8, "android.permission.health.WRITE_MENSTRUATION"

    const/16 v12, 0x14

    invoke-interface {v2, v12, v6, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 662
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v17

    .line 663
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 664
    const/16 v6, 0x29

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 665
    invoke-interface {v2, v7}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/MindfulnessSessionRecord;

    .line 666
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 667
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 668
    const/16 v6, 0x29

    const-string v8, "android.permission.health.READ_MINDFULNESS"

    const-string v12, "android.permission.health.WRITE_MINDFULNESS"

    invoke-interface {v2, v6, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 672
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v15

    .line 673
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 674
    const/16 v6, 0x8

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 675
    invoke-interface {v2, v13}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/NutritionRecord;

    .line 676
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 677
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 678
    const/16 v6, 0x18

    const-string v8, "android.permission.health.READ_NUTRITION"

    const-string v12, "android.permission.health.WRITE_NUTRITION"

    invoke-interface {v2, v6, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 682
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v24

    .line 683
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 684
    const/16 v6, 0x1e

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 685
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/OvulationTestRecord;

    .line 686
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;

    .line 687
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 688
    const/16 v6, 0x15

    const-string v8, "android.permission.health.READ_OVULATION_TEST"

    const-string v12, "android.permission.health.WRITE_OVULATION_TEST"

    invoke-interface {v2, v6, v8, v12}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 692
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v10

    .line 693
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 694
    const/16 v6, 0x16

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 695
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/OxygenSaturationRecord;

    .line 696
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 697
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 698
    const/16 v6, 0x1f

    const-string v8, "android.permission.health.READ_OXYGEN_SATURATION"

    const-string v10, "android.permission.health.WRITE_OXYGEN_SATURATION"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 702
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x1e

    aput-object v2, v1, v6

    .line 703
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 704
    const/16 v6, 0x28

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 705
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord;

    .line 706
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 707
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 708
    const/16 v6, 0x28

    const-string v8, "android.permission.health.READ_PLANNED_EXERCISE"

    const-string v10, "android.permission.health.WRITE_PLANNED_EXERCISE"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 712
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x1f

    aput-object v2, v1, v6

    .line 713
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 714
    const/16 v6, 0xd

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 715
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/PowerRecord;

    .line 716
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/PowerRecordInternal;

    .line 717
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 718
    const/16 v6, 0x24

    const-string v8, "android.permission.health.READ_POWER"

    const-string v10, "android.permission.health.WRITE_POWER"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 720
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x20

    aput-object v2, v1, v6

    .line 721
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 722
    const/16 v6, 0x1f

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 723
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/RespiratoryRateRecord;

    .line 724
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 725
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 726
    const/16 v6, 0x20

    const-string v8, "android.permission.health.READ_RESPIRATORY_RATE"

    const-string v10, "android.permission.health.WRITE_RESPIRATORY_RATE"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 730
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v21

    .line 731
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 732
    move/from16 v6, v21

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 733
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/RestingHeartRateRecord;

    .line 734
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 735
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 736
    const/16 v6, 0x22

    const-string v8, "android.permission.health.READ_RESTING_HEART_RATE"

    const-string v10, "android.permission.health.WRITE_RESTING_HEART_RATE"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 740
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    aput-object v2, v1, v6

    .line 741
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 742
    move/from16 v6, v24

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 743
    invoke-interface {v2, v11}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/SexualActivityRecord;

    .line 744
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 745
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 746
    const/16 v6, 0x16

    const-string v8, "android.permission.health.READ_SEXUAL_ACTIVITY"

    const-string v10, "android.permission.health.WRITE_SEXUAL_ACTIVITY"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 750
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x23

    aput-object v2, v1, v6

    .line 751
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 752
    const/16 v6, 0x27

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 753
    invoke-interface {v2, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/datatypes/SkinTemperatureRecord;

    .line 754
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v6, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 755
    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 756
    const/16 v6, 0x27

    const-string v8, "android.permission.health.READ_SKIN_TEMPERATURE"

    const-string v10, "android.permission.health.WRITE_SKIN_TEMPERATURE"

    invoke-interface {v2, v6, v8, v10}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 760
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v6, 0x24

    aput-object v2, v1, v6

    .line 761
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 762
    const/16 v6, 0x26

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 763
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/SleepSessionRecord;

    .line 764
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 765
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 766
    const-string v5, "android.permission.health.READ_SLEEP"

    const-string v6, "android.permission.health.WRITE_SLEEP"

    move/from16 v8, v19

    invoke-interface {v2, v8, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 768
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v5, 0x25

    aput-object v2, v1, v5

    .line 769
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 770
    const/16 v5, 0xe

    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 771
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/SpeedRecord;

    .line 772
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;

    .line 773
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 774
    const/16 v5, 0x25

    const-string v6, "android.permission.health.READ_SPEED"

    const-string v8, "android.permission.health.WRITE_SPEED"

    invoke-interface {v2, v5, v6, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 776
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v5, 0x26

    aput-object v2, v1, v5

    .line 777
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 778
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 779
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/StepsRecord;

    .line 780
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 781
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 782
    const-string v5, "android.permission.health.READ_STEPS"

    const-string v6, "android.permission.health.WRITE_STEPS"

    invoke-interface {v2, v9, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 784
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v5, 0x27

    aput-object v2, v1, v5

    .line 785
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 786
    const/16 v5, 0xf

    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 787
    invoke-interface {v2, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/StepsCadenceRecord;

    .line 788
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;

    .line 789
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 790
    const-string v5, "android.permission.health.READ_STEPS"

    const-string v6, "android.permission.health.WRITE_STEPS"

    invoke-interface {v2, v9, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 792
    invoke-interface {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v2

    const/16 v5, 0x28

    aput-object v2, v1, v5

    .line 793
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->symptoms()Z

    move-result v2

    if-eqz v2, :cond_987

    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isSymptomsEnabled()Z

    move-result v2

    if-eqz v2, :cond_987

    .line 794
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v2

    .line 795
    const/16 v5, 0x2c

    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v2

    .line 796
    const/16 v6, 0x8

    invoke-interface {v2, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/datatypes/SymptomRecord;

    .line 797
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v2

    const-class v5, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 798
    invoke-interface {v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 799
    const/16 v5, 0x39

    const-string v6, "android.permission.health.READ_SYMPTOM_COUGH"

    const-string v8, "android.permission.health.WRITE_SYMPTOM_COUGH"

    invoke-interface {v2, v5, v6, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 803
    const/16 v5, 0x2d

    const-string v6, "android.permission.health.READ_SYMPTOM_ABDOMINAL_PAIN"

    const-string v8, "android.permission.health.WRITE_SYMPTOM_ABDOMINAL_PAIN"

    invoke-interface {v2, v5, v6, v8}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v2

    .line 807
    const-string v5, "android.permission.health.READ_SYMPTOM_ACNE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_ACNE"

    invoke-interface {v2, v0, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 811
    const/16 v2, 0x2f

    const-string v5, "android.permission.health.READ_SYMPTOM_BACK_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BACK_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 815
    const/16 v2, 0x30

    const-string v5, "android.permission.health.READ_SYMPTOM_BLOATING"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BLOATING"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 819
    const/16 v2, 0x31

    const-string v5, "android.permission.health.READ_SYMPTOM_BRAIN_FOG"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BRAIN_FOG"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 823
    const/16 v2, 0x32

    const-string v5, "android.permission.health.READ_SYMPTOM_BREAST_TENDERNESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BREAST_TENDERNESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 827
    const/16 v2, 0x33

    const-string v5, "android.permission.health.READ_SYMPTOM_BRITTLE_NAILS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BRITTLE_NAILS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 831
    const/16 v2, 0x34

    const-string v5, "android.permission.health.READ_SYMPTOM_BURNING_MOUTH"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_BURNING_MOUTH"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 835
    const/16 v2, 0x35

    const-string v5, "android.permission.health.READ_SYMPTOM_CHEST_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CHEST_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 839
    const/16 v2, 0x36

    const-string v5, "android.permission.health.READ_SYMPTOM_CHEST_TIGHTNESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CHEST_TIGHTNESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 843
    const/16 v2, 0x37

    const-string v5, "android.permission.health.READ_SYMPTOM_CHILLS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CHILLS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 847
    const/16 v2, 0x38

    const-string v5, "android.permission.health.READ_SYMPTOM_CONSTIPATION"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CONSTIPATION"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 851
    const/16 v2, 0x3a

    const-string v5, "android.permission.health.READ_SYMPTOM_CRAMPS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CRAMPS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 855
    const/16 v2, 0x3b

    const-string v5, "android.permission.health.READ_SYMPTOM_CRAVINGS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_CRAVINGS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 859
    const/16 v2, 0x3c

    const-string v5, "android.permission.health.READ_SYMPTOM_DEHYDRATION"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_DEHYDRATION"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 863
    const/16 v2, 0x3d

    const-string v5, "android.permission.health.READ_SYMPTOM_DIARRHEA"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_DIARRHEA"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 867
    const/16 v2, 0x3e

    const-string v5, "android.permission.health.READ_SYMPTOM_DIFFICULTY_SWALLOWING"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_DIFFICULTY_SWALLOWING"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 872
    const/16 v2, 0x3f

    const-string v5, "android.permission.health.READ_SYMPTOM_DIZZINESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_DIZZINESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 876
    const/16 v2, 0x40

    const-string v5, "android.permission.health.READ_SYMPTOM_DRY_SKIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_DRY_SKIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 880
    const/16 v2, 0x41

    const-string v5, "android.permission.health.READ_SYMPTOM_EARACHES"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_EARACHES"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 884
    const/16 v2, 0x42

    const-string v5, "android.permission.health.READ_SYMPTOM_FATIGUE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_FATIGUE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 888
    const/16 v2, 0x43

    const-string v5, "android.permission.health.READ_SYMPTOM_FEVER"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_FEVER"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 892
    const/16 v2, 0x44

    const-string v5, "android.permission.health.READ_SYMPTOM_GENERALIZED_BODY_ACHE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_GENERALIZED_BODY_ACHE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 897
    const/16 v2, 0x45

    const-string v5, "android.permission.health.READ_SYMPTOM_HAIR_LOSS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_HAIR_LOSS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 901
    const/16 v2, 0x46

    const-string v5, "android.permission.health.READ_SYMPTOM_HEADACHE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_HEADACHE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 905
    const/16 v2, 0x47

    const-string v5, "android.permission.health.READ_SYMPTOM_HEARTBURN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_HEARTBURN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 909
    const/16 v2, 0x48

    const-string v5, "android.permission.health.READ_SYMPTOM_HEART_PALPITATIONS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_HEART_PALPITATIONS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 913
    const/16 v2, 0x49

    const-string v5, "android.permission.health.READ_SYMPTOM_HOT_FLASHES"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_HOT_FLASHES"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 917
    const/16 v2, 0x4a

    const-string v5, "android.permission.health.READ_SYMPTOM_INSOMNIA"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_INSOMNIA"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 921
    const/16 v2, 0x4b

    const-string v5, "android.permission.health.READ_SYMPTOM_JOINT_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_JOINT_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 925
    const/16 v2, 0x4c

    const-string v5, "android.permission.health.READ_SYMPTOM_JOINT_STIFFNESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_JOINT_STIFFNESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 929
    const/16 v2, 0x4d

    const-string v5, "android.permission.health.READ_SYMPTOM_LOSS_OF_APPETITE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_LOSS_OF_APPETITE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 933
    const/16 v2, 0x4e

    const-string v5, "android.permission.health.READ_SYMPTOM_LOSS_OF_CONSCIOUSNESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_LOSS_OF_CONSCIOUSNESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 938
    const/16 v2, 0x4f

    const-string v5, "android.permission.health.READ_SYMPTOM_LOWER_BACK_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_LOWER_BACK_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 942
    const/16 v2, 0x50

    const-string v5, "android.permission.health.READ_SYMPTOM_MEMORY_LAPSE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_MEMORY_LAPSE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 946
    const/16 v2, 0x51

    const-string v5, "android.permission.health.READ_SYMPTOM_MOOD_CHANGE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_MOOD_CHANGE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 950
    const/16 v2, 0x52

    const-string v5, "android.permission.health.READ_SYMPTOM_MUSCLE_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_MUSCLE_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 954
    const/16 v2, 0x53

    const-string v5, "android.permission.health.READ_SYMPTOM_NAUSEA"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_NAUSEA"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 958
    const/16 v2, 0x54

    const-string v5, "android.permission.health.READ_SYMPTOM_NIGHT_SWEATS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_NIGHT_SWEATS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 962
    const/16 v2, 0x55

    const-string v5, "android.permission.health.READ_SYMPTOM_PELVIC_PAIN"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_PELVIC_PAIN"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 966
    const/16 v2, 0x56

    const-string v5, "android.permission.health.READ_SYMPTOM_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 971
    const/16 v2, 0x57

    const-string v5, "android.permission.health.READ_SYMPTOM_REDUCED_CAPACITY_FOR_EXERCISE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_REDUCED_CAPACITY_FOR_EXERCISE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 976
    const/16 v2, 0x58

    const-string v5, "android.permission.health.READ_SYMPTOM_RUNNY_NOSE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_RUNNY_NOSE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 980
    const/16 v2, 0x59

    const-string v5, "android.permission.health.READ_SYMPTOM_SHORTNESS_OF_BREATH"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SHORTNESS_OF_BREATH"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 985
    const/16 v2, 0x5a

    const-string v5, "android.permission.health.READ_SYMPTOM_SKIPPED_HEARTBEAT"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SKIPPED_HEARTBEAT"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 989
    const/16 v2, 0x5c

    const-string v5, "android.permission.health.READ_SYMPTOM_SLEEPINESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SLEEPINESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 993
    const/16 v2, 0x5b

    const-string v5, "android.permission.health.READ_SYMPTOM_SLEEP_CHANGES"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SLEEP_CHANGES"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 997
    const/16 v2, 0x5d

    const-string v5, "android.permission.health.READ_SYMPTOM_SNEEZING"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SNEEZING"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1001
    const/16 v2, 0x5e

    const-string v5, "android.permission.health.READ_SYMPTOM_SNORE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SNORE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1005
    const/16 v2, 0x5f

    const-string v5, "android.permission.health.READ_SYMPTOM_SORE_THROAT"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_SORE_THROAT"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1009
    const/16 v2, 0x60

    const-string v5, "android.permission.health.READ_SYMPTOM_STOMACH_ACHE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_STOMACH_ACHE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1013
    const/16 v2, 0x61

    const-string v5, "android.permission.health.READ_SYMPTOM_STUFFY_NOSE"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_STUFFY_NOSE"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1017
    const/16 v2, 0x62

    const-string v5, "android.permission.health.READ_SYMPTOM_UNEXPLAINED_WEIGHT_CHANGES"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_UNEXPLAINED_WEIGHT_CHANGES"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1022
    const/16 v2, 0x63

    const-string v5, "android.permission.health.READ_SYMPTOM_VAGINAL_DRYNESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_VAGINAL_DRYNESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1026
    const/16 v2, 0x64

    const-string v5, "android.permission.health.READ_SYMPTOM_VAGINAL_ITCHINESS"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_VAGINAL_ITCHINESS"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1030
    const/16 v2, 0x65

    const-string v5, "android.permission.health.READ_SYMPTOM_VOMITING"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_VOMITING"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1034
    const/16 v2, 0x66

    const-string v5, "android.permission.health.READ_SYMPTOM_WATER_RETENTION"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_WATER_RETENTION"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1038
    const/16 v2, 0x67

    const-string v5, "android.permission.health.READ_SYMPTOM_WHEEZING"

    const-string v6, "android.permission.health.WRITE_SYMPTOM_WHEEZING"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1042
    invoke-interface {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v6

    goto :goto_988

    .line 1043
    :cond_987
    const/4 v6, 0x0

    :goto_988
    const/16 v0, 0x29

    aput-object v6, v1, v0

    .line 1044
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v0

    .line 1045
    move/from16 v2, v18

    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v0

    .line 1046
    invoke-interface {v0, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;

    .line 1047
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 1048
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1049
    const/16 v2, 0x23

    const-string v5, "android.permission.health.READ_TOTAL_CALORIES_BURNED"

    const-string v6, "android.permission.health.WRITE_TOTAL_CALORIES_BURNED"

    invoke-interface {v0, v2, v5, v6}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1053
    invoke-interface {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v0

    aput-object v0, v1, v16

    .line 1054
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v0

    .line 1055
    const/16 v2, 0x12

    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v0

    .line 1056
    invoke-interface {v0, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/datatypes/Vo2MaxRecord;

    .line 1057
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 1058
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1059
    const-string v2, "android.permission.health.READ_VO2_MAX"

    const-string v5, "android.permission.health.WRITE_VO2_MAX"

    invoke-interface {v0, v7, v2, v5}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1063
    invoke-interface {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v0

    const/16 v2, 0x2b

    aput-object v0, v1, v2

    .line 1064
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v0

    .line 1065
    move/from16 v2, v17

    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v0

    .line 1066
    invoke-interface {v0, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/datatypes/WeightRecord;

    .line 1067
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/internal/datatypes/WeightRecordInternal;

    .line 1068
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1069
    const-string v2, "android.permission.health.READ_WEIGHT"

    const-string v3, "android.permission.health.WRITE_WEIGHT"

    move/from16 v5, v20

    invoke-interface {v0, v5, v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1071
    invoke-interface {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v0

    const/16 v2, 0x2c

    aput-object v0, v1, v2

    .line 1072
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;

    move-result-object v0

    .line 1073
    invoke-interface {v0, v9}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;->setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;

    move-result-object v0

    .line 1074
    invoke-interface {v0, v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;->setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/datatypes/WheelchairPushesRecord;

    .line 1075
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;->setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;

    move-result-object v0

    const-class v2, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;

    .line 1076
    invoke-interface {v0, v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;->setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1077
    const-string v2, "android.permission.health.READ_WHEELCHAIR_PUSHES"

    const-string v3, "android.permission.health.WRITE_WHEELCHAIR_PUSHES"

    const/16 v6, 0x8

    invoke-interface {v0, v6, v2, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;

    move-result-object v0

    .line 1081
    invoke-interface {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;->build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    move-result-object v0

    const/16 v2, 0x2d

    aput-object v0, v1, v2

    .line 380
    invoke-static {v1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptors$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptors$$ExternalSyntheticLambda0;-><init>()V

    .line 1082
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1083
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 380
    return-object v0
.end method
