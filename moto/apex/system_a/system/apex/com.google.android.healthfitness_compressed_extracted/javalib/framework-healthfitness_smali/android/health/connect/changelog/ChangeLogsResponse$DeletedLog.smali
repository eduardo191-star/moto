.class public final Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;
.super Ljava/lang/Object;
.source "ChangeLogsResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/changelog/ChangeLogsResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DeletedLog"
.end annotation


# instance fields
.field private final blacklist mDeletedRecordId:Ljava/lang/String;

.field private final blacklist mDeletedTime:Ljava/time/Instant;


# direct methods
.method public constructor whitelist <init>(Ljava/lang/String;J)V
    .registers 5
    .param p1, "deletedRecordId"    # Ljava/lang/String;
    .param p2, "deletedTime"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    iput-object p1, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    .line 262
    invoke-static {p2, p3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    .line 263
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Ljava/time/Instant;)V
    .registers 3
    .param p1, "deletedRecordId"    # Ljava/lang/String;
    .param p2, "deletedTime"    # Ljava/time/Instant;

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 267
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iput-object p1, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    .line 270
    iput-object p2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    .line 271
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 287
    instance-of v0, p1, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    move-object v0, p1

    check-cast v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;

    .line 288
    .local v0, "that":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;
    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    .line 289
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    nop

    .line 288
    :goto_1f
    return v1

    .line 287
    .end local v0    # "that":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;
    :cond_20
    return v1
.end method

.method public whitelist getDeletedRecordId()Ljava/lang/String;
    .registers 2

    .line 276
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getDeletedTime()Ljava/time/Instant;
    .registers 2

    .line 282
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 294
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedRecordId:Ljava/lang/String;

    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;->mDeletedTime:Ljava/time/Instant;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
