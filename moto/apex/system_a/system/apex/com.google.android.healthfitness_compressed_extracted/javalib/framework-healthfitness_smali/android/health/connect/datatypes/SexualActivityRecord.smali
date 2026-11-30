.class public final Landroid/health/connect/datatypes/SexualActivityRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "SexualActivityRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x1c
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/SexualActivityRecord$SexualActivityProtectionUsed;,
        Landroid/health/connect/datatypes/SexualActivityRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mProtectionUsed:I


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZ)V
    .registers 8
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "protectionUsed"    # I
    .param p5, "skipValidation"    # Z

    .line 54
    invoke-direct {p0, p1, p2, p3, p5}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 55
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Landroid/health/connect/datatypes/SexualActivityRecord$SexualActivityProtectionUsed;->VALID_TYPES:Ljava/util/Set;

    const-class v1, Landroid/health/connect/datatypes/SexualActivityRecord$SexualActivityProtectionUsed;

    .line 61
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-static {p4, v0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 62
    iput p4, p0, Landroid/health/connect/datatypes/SexualActivityRecord;->mProtectionUsed:I

    .line 63
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZLandroid/health/connect/datatypes/SexualActivityRecord-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/datatypes/SexualActivityRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 107
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 108
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return v2

    .line 109
    :cond_c
    instance-of v1, p1, Landroid/health/connect/datatypes/SexualActivityRecord;

    if-eqz v1, :cond_20

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/SexualActivityRecord;

    .line 110
    .local v1, "that":Landroid/health/connect/datatypes/SexualActivityRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->getProtectionUsed()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/SexualActivityRecord;->getProtectionUsed()I

    move-result v4

    if-ne v3, v4, :cond_1e

    goto :goto_1f

    :cond_1e
    move v0, v2

    :goto_1f
    return v0

    .line 109
    .end local v1    # "that":Landroid/health/connect/datatypes/SexualActivityRecord;
    :cond_20
    return v2
.end method

.method public whitelist getProtectionUsed()I
    .registers 2

    .line 70
    iget v0, p0, Landroid/health/connect/datatypes/SexualActivityRecord;->mProtectionUsed:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 116
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->getProtectionUsed()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 36
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;
    .registers 4

    .line 181
    new-instance v0, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;-><init>()V

    .line 183
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 184
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 185
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SexualActivityRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 186
    iget v1, p0, Landroid/health/connect/datatypes/SexualActivityRecord;->mProtectionUsed:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setProtectionUsed(I)Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 187
    return-object v0
.end method
