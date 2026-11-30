.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/MenstruationPeriodRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "menstruation_period_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final bridge synthetic populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 3

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;

    .line 2
    .line 3
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 2

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method
