.class public final Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;
.super Ljava/lang/Object;
.source "ChangeLogsResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/changelog/ChangeLogsResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DeletedMedicalResource"
.end annotation


# instance fields
.field private final blacklist mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

.field private final blacklist mDeletedTime:Ljava/time/Instant;


# direct methods
.method public constructor whitelist <init>(Landroid/health/connect/MedicalResourceId;Ljava/time/Instant;)V
    .registers 3
    .param p1, "deletedMedicalResourceId"    # Landroid/health/connect/MedicalResourceId;
    .param p2, "deletedTime"    # Ljava/time/Instant;

    .line 321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 322
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    iput-object p1, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    .line 325
    iput-object p2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedTime:Ljava/time/Instant;

    .line 326
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 348
    instance-of v0, p1, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    move-object v0, p1

    check-cast v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;

    .line 349
    .local v0, "that":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;
    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedTime:Ljava/time/Instant;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedTime:Ljava/time/Instant;

    .line 350
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    nop

    .line 349
    :goto_1f
    return v1

    .line 348
    .end local v0    # "that":Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;
    :cond_20
    return v1
.end method

.method public whitelist getDataSourceId()Ljava/lang/String;
    .registers 2

    .line 337
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    invoke-virtual {v0}, Landroid/health/connect/MedicalResourceId;->getDataSourceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getDeletedMedicalResourceId()Landroid/health/connect/MedicalResourceId;
    .registers 2

    .line 331
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    return-object v0
.end method

.method public whitelist getDeletedTime()Ljava/time/Instant;
    .registers 2

    .line 343
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedTime:Ljava/time/Instant;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 355
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedMedicalResourceId:Landroid/health/connect/MedicalResourceId;

    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;->mDeletedTime:Ljava/time/Instant;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
