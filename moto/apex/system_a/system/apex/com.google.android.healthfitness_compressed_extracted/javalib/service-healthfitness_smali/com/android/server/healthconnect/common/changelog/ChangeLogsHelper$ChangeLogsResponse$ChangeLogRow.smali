.class public interface abstract Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static -$$Nest$smreadFromCursor(Landroid/database/Cursor;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;
    .registers 6

    .line 1
    const-string v0, "time"

    .line 2
    .line 3
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "operation_type"

    .line 16
    .line 17
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const-string v2, "record_type"

    .line 26
    .line 27
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    invoke-interface {p0, v3}, Landroid/database/Cursor;->isNull(I)Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const-string v4, "uuids"

    .line 36
    .line 37
    if-nez v3, :cond_40

    .line 38
    .line 39
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getBlob(I)[B

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->bytesToUuids([B)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    new-instance v3, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 60
    .line 61
    invoke-direct {v3, v0, v1, v2, p0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;-><init>(Ljava/time/Instant;IILjava/util/List;)V

    .line 62
    .line 63
    .line 64
    return-object v3

    .line 65
    :cond_40
    const-string v2, "medical_resource_type"

    .line 66
    .line 67
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    invoke-interface {p0, v3}, Landroid/database/Cursor;->isNull(I)Z

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    if-nez v3, :cond_66

    .line 76
    .line 77
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getBlob(I)[B

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-static {p0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->toMedicalResourceIdList([B)Ljava/util/List;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    new-instance v3, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 98
    .line 99
    invoke-direct {v3, v0, v1, v2, p0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;-><init>(Ljava/time/Instant;IILjava/util/List;)V

    .line 100
    .line 101
    .line 102
    return-object v3

    .line 103
    :cond_66
    const-string p0, "Invalid change log row"

    .line 104
    .line 105
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    const/4 p0, 0x0

    .line 109
    return-object p0
.end method


# virtual methods
.method public abstract count()I
.end method

.method public abstract operationType()I
.end method
