.class public final Landroid/app/appsearch/stats/SchemaMigrationStats;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;,
        Landroid/app/appsearch/stats/SchemaMigrationStats$SchemaMigrationCallType;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/stats/SchemaMigrationStats;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist FIRST_CALL_GET_INCOMPATIBLE:I = 0x1

.field public static final blacklist NO_MIGRATION:I = 0x0

.field public static final blacklist SECOND_CALL_APPLY_NEW_SCHEMA:I = 0x2


# instance fields
.field private final blacklist mDatabase:Ljava/lang/String;

.field private final blacklist mEnabledFeatures:J

.field private final blacklist mExecutorAcquisitionLatencyMillis:I

.field private final blacklist mFirstSetSchemaLatencyMillis:I

.field private final blacklist mGetSchemaLatencyMillis:I

.field private final blacklist mIsFirstSetSchemaSuccess:Z

.field private final blacklist mMigrationFailureCount:I

.field private final blacklist mPackageName:Ljava/lang/String;

.field private final blacklist mQueryAndTransformLatencyMillis:I

.field private final blacklist mSaveDocumentLatencyMillis:I

.field private final blacklist mSecondSetSchemaLatencyMillis:I

.field private final blacklist mStatusCode:I

.field private final blacklist mTotalLatencyMillis:I

.field private final blacklist mTotalNeedMigratedDocumentCount:I

.field private final blacklist mTotalSuccessMigratedDocumentCount:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDatabase(Landroid/app/appsearch/stats/SchemaMigrationStats;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mDatabase:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEnabledFeatures(Landroid/app/appsearch/stats/SchemaMigrationStats;)J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mEnabledFeatures:J

    .line 2
    .line 3
    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmExecutorAcquisitionLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mExecutorAcquisitionLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFirstSetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mFirstSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mGetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsFirstSetSchemaSuccess(Landroid/app/appsearch/stats/SchemaMigrationStats;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mIsFirstSetSchemaSuccess:Z

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMigrationFailureCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mMigrationFailureCount:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPackageName(Landroid/app/appsearch/stats/SchemaMigrationStats;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mPackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmQueryAndTransformLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mQueryAndTransformLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSaveDocumentLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSaveDocumentLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecondSetSchemaLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSecondSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStatusCode(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mStatusCode:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTotalLatencyMillis(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTotalNeedMigratedDocumentCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalNeedMigratedDocumentCount:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTotalSuccessMigratedDocumentCount(Landroid/app/appsearch/stats/SchemaMigrationStats;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalSuccessMigratedDocumentCount:I

    .line 2
    .line 3
    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/stats/SchemaMigrationStatsCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/stats/SchemaMigrationStatsCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;IIIIIIZIIIIIJ)V
    .registers 17

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    iput-object p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mPackageName:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mDatabase:Ljava/lang/String;

    .line 4
    iput p3, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mStatusCode:I

    .line 5
    iput p4, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mExecutorAcquisitionLatencyMillis:I

    .line 6
    iput p5, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalLatencyMillis:I

    .line 7
    iput p6, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mGetSchemaLatencyMillis:I

    .line 8
    iput p7, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mQueryAndTransformLatencyMillis:I

    .line 9
    iput p8, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mFirstSetSchemaLatencyMillis:I

    .line 10
    iput-boolean p9, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mIsFirstSetSchemaSuccess:Z

    .line 11
    iput p10, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSecondSetSchemaLatencyMillis:I

    .line 12
    iput p11, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSaveDocumentLatencyMillis:I

    .line 13
    iput p12, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalNeedMigratedDocumentCount:I

    .line 14
    iput p13, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mMigrationFailureCount:I

    .line 15
    iput p14, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalSuccessMigratedDocumentCount:I

    move-wide p1, p15

    .line 16
    iput-wide p1, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mEnabledFeatures:J

    return-void
.end method


# virtual methods
.method public blacklist getDatabase()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mDatabase:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getEnabledFeatures()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mEnabledFeatures:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getExecutorAcquisitionLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mExecutorAcquisitionLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getFirstSetSchemaLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mFirstSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getGetSchemaLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mGetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getMigrationFailureCount()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mMigrationFailureCount:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mPackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getQueryAndTransformLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mQueryAndTransformLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getSaveDocumentLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSaveDocumentLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getSecondSetSchemaLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSecondSetSchemaLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getStatusCode()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mStatusCode:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getTotalLatencyMillis()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalLatencyMillis:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getTotalNeedMigratedDocumentCount()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalNeedMigratedDocumentCount:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getTotalSuccessMigratedDocumentCount()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalSuccessMigratedDocumentCount:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist isFirstSetSchemaSuccess()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mIsFirstSetSchemaSuccess:Z

    .line 2
    .line 3
    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mPackageName:Ljava/lang/String;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    iget-object v1, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mDatabase:Ljava/lang/String;

    .line 7
    .line 8
    iget v3, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mStatusCode:I

    .line 9
    .line 10
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    iget v4, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mExecutorAcquisitionLatencyMillis:I

    .line 15
    .line 16
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    iget v5, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalLatencyMillis:I

    .line 21
    .line 22
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    iget v6, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mGetSchemaLatencyMillis:I

    .line 27
    .line 28
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    iget v7, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mQueryAndTransformLatencyMillis:I

    .line 33
    .line 34
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v7

    .line 38
    iget v8, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mFirstSetSchemaLatencyMillis:I

    .line 39
    .line 40
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v8

    .line 44
    iget-boolean v9, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mIsFirstSetSchemaSuccess:Z

    .line 45
    .line 46
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 47
    .line 48
    .line 49
    move-result-object v9

    .line 50
    iget v10, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSecondSetSchemaLatencyMillis:I

    .line 51
    .line 52
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v10

    .line 56
    iget v11, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mSaveDocumentLatencyMillis:I

    .line 57
    .line 58
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v11

    .line 62
    iget v12, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalNeedMigratedDocumentCount:I

    .line 63
    .line 64
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v12

    .line 68
    iget v13, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mMigrationFailureCount:I

    .line 69
    .line 70
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object v13

    .line 74
    iget v14, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mTotalSuccessMigratedDocumentCount:I

    .line 75
    .line 76
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 77
    .line 78
    .line 79
    move-result-object v14

    .line 80
    move-object v15, v1

    .line 81
    iget-wide v0, v0, Landroid/app/appsearch/stats/SchemaMigrationStats;->mEnabledFeatures:J

    .line 82
    .line 83
    invoke-static {v0, v1}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    move-object v1, v14

    .line 88
    move-object v14, v0

    .line 89
    move-object v0, v2

    .line 90
    move-object v2, v3

    .line 91
    move-object v3, v4

    .line 92
    move-object v4, v5

    .line 93
    move-object v5, v6

    .line 94
    move-object v6, v7

    .line 95
    move-object v7, v8

    .line 96
    move-object v8, v9

    .line 97
    move-object v9, v10

    .line 98
    move-object v10, v11

    .line 99
    move-object v11, v12

    .line 100
    move-object v12, v13

    .line 101
    move-object v13, v1

    .line 102
    move-object v1, v15

    .line 103
    filled-new-array/range {v0 .. v14}, [Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    const-string v1, "SchemaMigrationStats {\n  packageName=%s,\n  database=%s,\n  statusCode=%d,\n  executorAcquisitionLatencyMillis=%d,\n  totalLatencyMillis=%d,\n  getSchemaLatencyMillis=%d,\n  queryAndTransformLatencyMillis=%d,\n  firstSetSchemaLatencyMillis=%d,\n  isFirstSetSchemaSuccess=%b,\n  secondSetSchemaLatencyMillis=%d,\n  saveDocumentLatencyMillis=%d,\n  totalNeedMigratedDocumentCount=%d,\n  migrationFailureCount=%d,\n  totalSuccessMigratedDocumentCount=%d,\n  enabledFeatures=%s\n}"

    .line 108
    .line 109
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/stats/SchemaMigrationStatsCreator;->writeToParcel(Landroid/app/appsearch/stats/SchemaMigrationStats;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
