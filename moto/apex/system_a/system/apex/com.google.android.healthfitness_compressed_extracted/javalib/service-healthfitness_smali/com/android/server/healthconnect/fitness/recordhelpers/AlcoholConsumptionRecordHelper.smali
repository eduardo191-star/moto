.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/AlcoholConsumptionRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ALCOHOL_BY_VOLUME_COLUMN_NAME:Ljava/lang/String; = "alcohol_by_volume"

.field public static final ALCOHOL_CONSUMPTION_RECORD_TABLE_NAME:Ljava/lang/String; = "alcohol_consumption_record_table"

.field public static final BEVERAGE_TYPE_COLUMN_NAME:Ljava/lang/String; = "beverage_type"

.field public static final NOTE_COLUMN_NAME:Ljava/lang/String; = "note"

.field public static final SERVING_COUNT_COLUMN_NAME:Ljava/lang/String; = "serving_count"

.field public static final SERVING_SIZE_COLUMN_NAME:Ljava/lang/String; = "serving_size"

.field public static final SERVING_VOLUME_LITERS_COLUMN_NAME:Ljava/lang/String; = "serving_volume_liters"

.field public static final TEMPORAL_TYPE_COLUMN_NAME:Ljava/lang/String; = "temporal_type"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    const/16 v0, 0x2d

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
    .registers 5

    .line 1
    const/4 p0, 0x7

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "serving_count"

    .line 7
    .line 8
    const-string v2, "INTEGER"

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
    const-string v1, "beverage_type"

    .line 19
    .line 20
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    aput-object v0, p0, v1

    .line 25
    .line 26
    new-instance v0, Landroid/util/Pair;

    .line 27
    .line 28
    const-string v1, "serving_size"

    .line 29
    .line 30
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    const/4 v1, 0x2

    .line 34
    aput-object v0, p0, v1

    .line 35
    .line 36
    new-instance v0, Landroid/util/Pair;

    .line 37
    .line 38
    const-string v1, "serving_volume_liters"

    .line 39
    .line 40
    const-string v3, "REAL"

    .line 41
    .line 42
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    const/4 v1, 0x3

    .line 46
    aput-object v0, p0, v1

    .line 47
    .line 48
    new-instance v0, Landroid/util/Pair;

    .line 49
    .line 50
    const-string v1, "alcohol_by_volume"

    .line 51
    .line 52
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    const/4 v1, 0x4

    .line 56
    aput-object v0, p0, v1

    .line 57
    .line 58
    new-instance v0, Landroid/util/Pair;

    .line 59
    .line 60
    const-string v1, "note"

    .line 61
    .line 62
    const-string v3, "TEXT"

    .line 63
    .line 64
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    const/4 v1, 0x5

    .line 68
    aput-object v0, p0, v1

    .line 69
    .line 70
    new-instance v0, Landroid/util/Pair;

    .line 71
    .line 72
    const-string v1, "temporal_type"

    .line 73
    .line 74
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    const/4 v1, 0x6

    .line 78
    aput-object v0, p0, v1

    .line 79
    .line 80
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "alcohol_consumption_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getTemporalType()I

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
    const-string v0, "temporal_type"

    .line 12
    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    const-string v0, "serving_count"

    .line 22
    .line 23
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getBeverageType()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    const-string v1, "beverage_type"

    .line 35
    .line 36
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 37
    .line 38
    .line 39
    const-string v0, "serving_size"

    .line 40
    .line 41
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getBeverageType()I

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-virtual {p1, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getServingVolumeLiters()D

    .line 56
    .line 57
    .line 58
    move-result-wide v0

    .line 59
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const-string v0, "serving_volume_liters"

    .line 64
    .line 65
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getAlcoholByVolume()D

    .line 69
    .line 70
    .line 71
    move-result-wide v0

    .line 72
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    const-string v0, "alcohol_by_volume"

    .line 77
    .line 78
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getNotes()Ljava/lang/CharSequence;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    check-cast p0, Ljava/lang/String;

    .line 86
    .line 87
    const-string p2, "note"

    .line 88
    .line 89
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "beverage_type"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setBeverageType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v0, "serving_volume_liters"

    .line 17
    .line 18
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 23
    .line 24
    .line 25
    move-result-wide v0

    .line 26
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setServingVolumeLiters(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    const-string v0, "alcohol_by_volume"

    .line 31
    .line 32
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setAlcoholByVolume(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const-string v0, "note"

    .line 45
    .line 46
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    const-string v0, "temporal_type"

    .line 59
    .line 60
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method
