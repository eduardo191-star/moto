.class public final Landroid/health/connect/datatypes/ElevationGainedRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "ElevationGainedRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x4
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/ElevationGainedRecord$Builder;
    }
.end annotation


# static fields
.field public static final whitelist ELEVATION_GAINED_TOTAL:Landroid/health/connect/datatypes/AggregationType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/health/connect/datatypes/AggregationType<",
            "Landroid/health/connect/datatypes/units/Length;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mElevation:Landroid/health/connect/datatypes/units/Length;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 136
    new-instance v0, Landroid/health/connect/datatypes/AggregationType;

    const/4 v1, 0x4

    const-class v2, Landroid/health/connect/datatypes/units/Length;

    const/4 v3, 0x6

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/health/connect/datatypes/AggregationType;-><init>(IIILjava/lang/Class;)V

    sput-object v0, Landroid/health/connect/datatypes/ElevationGainedRecord;->ELEVATION_GAINED_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Length;Z)V
    .registers 16
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "elevation"    # Landroid/health/connect/datatypes/units/Length;
    .param p7, "skipValidation"    # Z

    .line 163
    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p7

    invoke-direct/range {v0 .. v7}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 171
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    if-nez p7, :cond_24

    .line 173
    nop

    .line 174
    invoke-virtual {p6}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v1

    .line 173
    const-wide v3, -0x3ed17b8000000000L    # -1000000.0

    const-wide v5, 0x412e848000000000L    # 1000000.0

    const-string v7, "elevation"

    invoke-static/range {v1 .. v7}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 176
    :cond_24
    iput-object p6, p0, Landroid/health/connect/datatypes/ElevationGainedRecord;->mElevation:Landroid/health/connect/datatypes/units/Length;

    .line 177
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Length;ZLandroid/health/connect/datatypes/ElevationGainedRecord-IA;)V
    .registers 9

    invoke-direct/range {p0 .. p7}, Landroid/health/connect/datatypes/ElevationGainedRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Length;Z)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 195
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 196
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 197
    :cond_c
    instance-of v0, p1, Landroid/health/connect/datatypes/ElevationGainedRecord;

    if-eqz v0, :cond_20

    move-object v0, p1

    check-cast v0, Landroid/health/connect/datatypes/ElevationGainedRecord;

    .line 198
    .local v0, "that":Landroid/health/connect/datatypes/ElevationGainedRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ElevationGainedRecord;->getElevation()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/ElevationGainedRecord;->getElevation()Landroid/health/connect/datatypes/units/Length;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/datatypes/units/Length;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 197
    .end local v0    # "that":Landroid/health/connect/datatypes/ElevationGainedRecord;
    :cond_20
    return v1
.end method

.method public whitelist getElevation()Landroid/health/connect/datatypes/units/Length;
    .registers 2

    .line 184
    iget-object v0, p0, Landroid/health/connect/datatypes/ElevationGainedRecord;->mElevation:Landroid/health/connect/datatypes/units/Length;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 206
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/ElevationGainedRecord;->getElevation()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;
    .registers 4

    .line 212
    new-instance v0, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;-><init>()V

    .line 214
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ElevationGainedRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 215
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 216
    iget-object v1, p0, Landroid/health/connect/datatypes/ElevationGainedRecord;->mElevation:Landroid/health/connect/datatypes/units/Length;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;->setElevation(D)Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 217
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 32
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ElevationGainedRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    move-result-object v0

    return-object v0
.end method
