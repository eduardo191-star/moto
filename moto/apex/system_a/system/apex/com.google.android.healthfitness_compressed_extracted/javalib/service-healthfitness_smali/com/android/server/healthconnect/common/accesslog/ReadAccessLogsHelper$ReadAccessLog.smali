.class public final Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mDataType:I

.field public mIsRecordWithinPast30Days:Z

.field public mReadTimeStamp:J

.field public mReaderPackage:Ljava/lang/String;

.field public mWriterPackage:Ljava/lang/String;


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    .line 1
    instance-of v0, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_31

    .line 5
    .line 6
    check-cast p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;

    .line 7
    .line 8
    iget v0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mDataType:I

    .line 9
    .line 10
    iget v2, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mDataType:I

    .line 11
    .line 12
    if-ne v0, v2, :cond_31

    .line 13
    .line 14
    iget-wide v2, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReadTimeStamp:J

    .line 15
    .line 16
    iget-wide v4, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReadTimeStamp:J

    .line 17
    .line 18
    cmp-long v0, v2, v4

    .line 19
    .line 20
    if-nez v0, :cond_31

    .line 21
    .line 22
    iget-boolean v0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mIsRecordWithinPast30Days:Z

    .line 23
    .line 24
    iget-boolean v2, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mIsRecordWithinPast30Days:Z

    .line 25
    .line 26
    if-ne v0, v2, :cond_31

    .line 27
    .line 28
    iget-object v0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReaderPackage:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v2, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReaderPackage:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_31

    .line 37
    .line 38
    iget-object p0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mWriterPackage:Ljava/lang/String;

    .line 39
    .line 40
    iget-object p1, p1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mWriterPackage:Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-eqz p0, :cond_31

    .line 47
    .line 48
    const/4 p0, 0x1

    .line 49
    return p0

    .line 50
    :cond_31
    return v1
.end method

.method public final hashCode()I
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReaderPackage:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mWriterPackage:Ljava/lang/String;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mDataType:I

    .line 6
    .line 7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iget-wide v3, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReadTimeStamp:J

    .line 12
    .line 13
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    iget-boolean p0, p0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mIsRecordWithinPast30Days:Z

    .line 18
    .line 19
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    return p0
.end method
