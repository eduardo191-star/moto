.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/SexualActivityRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getInstantRecordColumnInfo()Ljava/util/List;
    .registers 3

    .line 1
    new-instance p0, Landroid/util/Pair;

    .line 2
    .line 3
    const-string v0, "protection_used"

    .line 4
    .line 5
    const-string v1, "INTEGER"

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "sexual_activity_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/InstantRecordInternal;)V
    .registers 3

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->getProtectionUsed()I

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
    const-string p2, "protection_used"

    .line 12
    .line 13
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/InstantRecordInternal;
    .registers 3

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "protection_used"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setProtectionUsed(I)Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
