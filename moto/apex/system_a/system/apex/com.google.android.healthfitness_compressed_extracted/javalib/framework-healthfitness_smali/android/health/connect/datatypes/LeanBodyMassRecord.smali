.class public final Landroid/health/connect/datatypes/LeanBodyMassRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "LeanBodyMassRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x1b
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/LeanBodyMassRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mMass:Landroid/health/connect/datatypes/units/Mass;


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;Z)V
    .registers 13
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "mass"    # Landroid/health/connect/datatypes/units/Mass;
    .param p5, "skipValidation"    # Z

    .line 49
    invoke-direct {p0, p1, p2, p3, p5}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 50
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    if-nez p5, :cond_21

    .line 55
    invoke-virtual {p4}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v0

    const-wide v4, 0x412e848000000000L    # 1000000.0

    const-string v6, "mass"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 57
    :cond_21
    iput-object p4, p0, Landroid/health/connect/datatypes/LeanBodyMassRecord;->mMass:Landroid/health/connect/datatypes/units/Mass;

    .line 58
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;ZLandroid/health/connect/datatypes/LeanBodyMassRecord-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/datatypes/LeanBodyMassRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;Z)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 76
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 77
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 78
    :cond_c
    instance-of v0, p1, Landroid/health/connect/datatypes/LeanBodyMassRecord;

    if-eqz v0, :cond_20

    move-object v0, p1

    check-cast v0, Landroid/health/connect/datatypes/LeanBodyMassRecord;

    .line 79
    .local v0, "that":Landroid/health/connect/datatypes/LeanBodyMassRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getMass()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getMass()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 78
    .end local v0    # "that":Landroid/health/connect/datatypes/LeanBodyMassRecord;
    :cond_20
    return v1
.end method

.method public whitelist getMass()Landroid/health/connect/datatypes/units/Mass;
    .registers 2

    .line 65
    iget-object v0, p0, Landroid/health/connect/datatypes/LeanBodyMassRecord;->mMass:Landroid/health/connect/datatypes/units/Mass;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 85
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getMass()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;
    .registers 4

    .line 146
    new-instance v0, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;-><init>()V

    .line 148
    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 149
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 150
    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 151
    iget-object v1, p0, Landroid/health/connect/datatypes/LeanBodyMassRecord;->mMass:Landroid/health/connect/datatypes/units/Mass;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->setMass(D)Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 152
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 31
    invoke-virtual {p0}, Landroid/health/connect/datatypes/LeanBodyMassRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    move-result-object v0

    return-object v0
.end method
