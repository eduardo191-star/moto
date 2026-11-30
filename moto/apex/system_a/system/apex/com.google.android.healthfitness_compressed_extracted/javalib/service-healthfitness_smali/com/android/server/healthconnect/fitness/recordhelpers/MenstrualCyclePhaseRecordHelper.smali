.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/MenstrualCyclePhaseRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final DAY_OF_CYCLE_COLUMN_NAME:Ljava/lang/String; = "day_of_cycle"

.field public static final PHASE_COLUMN_NAME:Ljava/lang/String; = "phase"

.field public static final TABLE_NAME:Ljava/lang/String; = "menstrual_cycle_phase_record_table"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    const/16 v0, 0x2e

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 4

    .line 1
    const/4 p0, 0x2

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "phase"

    .line 7
    .line 8
    const-string v2, "INTEGER NOT NULL"

    .line 9
    .line 10
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    aput-object v0, p0, v1

    .line 15
    .line 16
    new-instance v0, Landroid/util/Pair;

    .line 17
    .line 18
    const-string v1, "day_of_cycle"

    .line 19
    .line 20
    const-string v2, "INTEGER"

    .line 21
    .line 22
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x1

    .line 26
    aput-object v0, p0, v1

    .line 27
    .line 28
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "menstrual_cycle_phase_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getPhase()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string v0, "phase"

    .line 12
    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getDayOfCycle()I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    const/4 p2, -0x1

    .line 21
    if-eq p0, p2, :cond_1b

    .line 22
    .line 23
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    const/4 p0, 0x0

    .line 29
    :goto_1c
    const-string p2, "day_of_cycle"

    .line 30
    .line 31
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "phase"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setPhase(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v0, "day_of_cycle"

    .line 17
    .line 18
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    invoke-interface {p1, v1}, Landroid/database/Cursor;->isNull(I)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_26

    .line 27
    .line 28
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setDayOfCycle(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 37
    .line 38
    .line 39
    :cond_26
    return-object p0
.end method
