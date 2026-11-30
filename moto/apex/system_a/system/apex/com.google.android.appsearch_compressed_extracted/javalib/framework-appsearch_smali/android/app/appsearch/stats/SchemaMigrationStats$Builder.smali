.class public Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/stats/SchemaMigrationStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field blacklist mDatabase:Ljava/lang/String;

.field blacklist mEnabledFeatures:J

.field blacklist mExecutorAcquisitionLatencyMillis:I

.field blacklist mFirstSetSchemaLatencyMillis:I

.field blacklist mGetSchemaLatencyMillis:I

.field blacklist mIsFirstSetSchemaSuccess:Z

.field blacklist mMigrationFailureCount:I

.field blacklist mPackageName:Ljava/lang/String;

.field blacklist mQueryAndTransformLatencyMillis:I

.field blacklist mSaveDocumentLatencyMillis:I

.field blacklist mSecondSetSchemaLatencyMillis:I

.field blacklist mStatusCode:I

.field blacklist mTotalLatencyMillis:I

.field blacklist mTotalNeedMigratedDocumentCount:I

.field blacklist mTotalSuccessMigratedDocumentCount:I


# direct methods
.method public constructor blacklist <init>(Landroid/app/appsearch/stats/SchemaMigrationStats;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmPackageName(Landroid/app/appsearch/stats/SchemaMigrationStats;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mPackageName:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmDatabase(Landroid/app/appsearch/stats/SchemaMigrationStats;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iput-object v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mDatabase:Ljava/lang/String;

    .line 18
    .line 19
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmStatusCode(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mStatusCode:I

    .line 24
    .line 25
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmExecutorAcquisitionLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 30
    .line 31
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmTotalLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalLatencyMillis:I

    .line 36
    .line 37
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmGetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mGetSchemaLatencyMillis:I

    .line 42
    .line 43
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmQueryAndTransformLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mQueryAndTransformLatencyMillis:I

    .line 48
    .line 49
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmFirstSetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mFirstSetSchemaLatencyMillis:I

    .line 54
    .line 55
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmIsFirstSetSchemaSuccess(Landroid/app/appsearch/stats/SchemaMigrationStats;)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    iput-boolean v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mIsFirstSetSchemaSuccess:Z

    .line 60
    .line 61
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmSecondSetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSecondSetSchemaLatencyMillis:I

    .line 66
    .line 67
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmSaveDocumentLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSaveDocumentLatencyMillis:I

    .line 72
    .line 73
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmTotalNeedMigratedDocumentCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalNeedMigratedDocumentCount:I

    .line 78
    .line 79
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmMigrationFailureCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mMigrationFailureCount:I

    .line 84
    .line 85
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmTotalSuccessMigratedDocumentCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    iput v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalSuccessMigratedDocumentCount:I

    .line 90
    .line 91
    invoke-static {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->-$$Nest$fgetmEnabledFeatures(Landroid/app/appsearch/stats/SchemaMigrationStats;)J

    .line 92
    .line 93
    .line 94
    move-result-wide v0

    .line 95
    iput-wide v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mEnabledFeatures:J

    .line 96
    .line 97
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mPackageName:Ljava/lang/String;

    .line 100
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mDatabase:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/app/appsearch/stats/SchemaMigrationStats;
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    iget-object v1, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    move-object v3, v2

    .line 9
    iget-object v2, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mDatabase:Ljava/lang/String;

    .line 10
    .line 11
    move-object v4, v3

    .line 12
    iget v3, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    move-object v5, v4

    .line 15
    iget v4, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 16
    .line 17
    move-object v6, v5

    .line 18
    iget v5, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalLatencyMillis:I

    .line 19
    .line 20
    move-object v7, v6

    .line 21
    iget v6, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mGetSchemaLatencyMillis:I

    .line 22
    .line 23
    move-object v8, v7

    .line 24
    iget v7, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mQueryAndTransformLatencyMillis:I

    .line 25
    .line 26
    move-object v9, v8

    .line 27
    iget v8, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mFirstSetSchemaLatencyMillis:I

    .line 28
    .line 29
    move-object v10, v9

    .line 30
    iget-boolean v9, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mIsFirstSetSchemaSuccess:Z

    .line 31
    .line 32
    move-object v11, v10

    .line 33
    iget v10, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSecondSetSchemaLatencyMillis:I

    .line 34
    .line 35
    move-object v12, v11

    .line 36
    iget v11, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSaveDocumentLatencyMillis:I

    .line 37
    .line 38
    move-object v13, v12

    .line 39
    iget v12, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalNeedMigratedDocumentCount:I

    .line 40
    .line 41
    move-object v14, v13

    .line 42
    iget v13, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mMigrationFailureCount:I

    .line 43
    .line 44
    move-object v15, v14

    .line 45
    iget v14, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalSuccessMigratedDocumentCount:I

    .line 46
    .line 47
    move-object/from16 v16, v1

    .line 48
    .line 49
    iget-wide v0, v0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mEnabledFeatures:J

    .line 50
    .line 51
    move-wide/from16 v17, v0

    .line 52
    .line 53
    move-object v0, v15

    .line 54
    move-object/from16 v1, v16

    .line 55
    .line 56
    move-wide/from16 v15, v17

    .line 57
    .line 58
    invoke-direct/range {v0 .. v16}, Landroid/app/appsearch/stats/SchemaMigrationStats;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIZIIIIIJ)V

    .line 59
    .line 60
    .line 61
    return-object v0
.end method

.method public blacklist setEnabledFeatures(J)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 3

    .line 1
    iput-wide p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mEnabledFeatures:J

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setExecutorAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setFirstSetSchemaLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mFirstSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setGetSchemaLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mGetSchemaLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setIsFirstSetSchemaSuccess(Z)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput-boolean p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mIsFirstSetSchemaSuccess:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setMigrationFailureCount(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mMigrationFailureCount:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setQueryAndTransformLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mQueryAndTransformLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setSaveDocumentLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSaveDocumentLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setSecondSetSchemaLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mSecondSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setStatusCode(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mStatusCode:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setTotalLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalLatencyMillis:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setTotalNeedMigratedDocumentCount(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalNeedMigratedDocumentCount:I

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist setTotalSuccessMigratedDocumentCount(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->mTotalSuccessMigratedDocumentCount:I

    .line 2
    .line 3
    return-object p0
.end method
