.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;


# instance fields
.field public synthetic val$recordInternal:Landroid/health/connect/internal/datatypes/RecordInternal;


# virtual methods
.method public final requiresUpdate(Landroid/database/Cursor;Landroid/content/ContentValues;)Z
    .registers 7

    .line 1
    const-string v0, "uuid"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsByteArray(Ljava/lang/String;)[B

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v3, 0x1

    .line 20
    if-nez v1, :cond_22

    .line 21
    .line 22
    invoke-static {v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p2, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$1;->val$recordInternal:Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 30
    .line 31
    invoke-virtual {p0, v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 32
    .line 33
    .line 34
    return v3

    .line 35
    :cond_22
    const-string p0, "client_record_version"

    .line 36
    .line 37
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 42
    .line 43
    .line 44
    move-result-wide v0

    .line 45
    invoke-virtual {p2, p0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 50
    .line 51
    .line 52
    move-result-wide p0

    .line 53
    cmp-long p0, p0, v0

    .line 54
    .line 55
    if-ltz p0, :cond_39

    .line 56
    .line 57
    return v3

    .line 58
    :cond_39
    const/4 p0, 0x0

    .line 59
    return p0
.end method
