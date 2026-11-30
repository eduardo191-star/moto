.class public final Landroid/health/connect/datatypes/SkinTemperatureRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "SkinTemperatureRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x27
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/SkinTemperatureRecord$SkinTemperatureMeasurementLocation;,
        Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;,
        Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;
    }
.end annotation


# static fields
.field public static final whitelist MEASUREMENT_LOCATION_FINGER:I = 0x1

.field public static final whitelist MEASUREMENT_LOCATION_TOE:I = 0x2

.field public static final whitelist MEASUREMENT_LOCATION_UNKNOWN:I = 0x0

.field public static final whitelist MEASUREMENT_LOCATION_WRIST:I = 0x3

.field public static final whitelist SKIN_TEMPERATURE_DELTA_AVG:Landroid/health/connect/datatypes/AggregationType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/health/connect/datatypes/AggregationType<",
            "Landroid/health/connect/datatypes/units/TemperatureDelta;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist SKIN_TEMPERATURE_DELTA_MAX:Landroid/health/connect/datatypes/AggregationType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/health/connect/datatypes/AggregationType<",
            "Landroid/health/connect/datatypes/units/TemperatureDelta;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist SKIN_TEMPERATURE_DELTA_MIN:Landroid/health/connect/datatypes/AggregationType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/health/connect/datatypes/AggregationType<",
            "Landroid/health/connect/datatypes/units/TemperatureDelta;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist VALID_MEASUREMENT_LOCATIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBaseline:Landroid/health/connect/datatypes/units/Temperature;

.field private final blacklist mDeltas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mMeasurementLocation:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 7

    .line 74
    new-instance v0, Landroid/health/connect/datatypes/AggregationType;

    const-class v1, Landroid/health/connect/datatypes/units/TemperatureDelta;

    const/16 v2, 0x54

    const/4 v3, 0x2

    const/16 v4, 0x27

    invoke-direct {v0, v2, v3, v4, v1}, Landroid/health/connect/datatypes/AggregationType;-><init>(IIILjava/lang/Class;)V

    sput-object v0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_AVG:Landroid/health/connect/datatypes/AggregationType;

    .line 86
    new-instance v0, Landroid/health/connect/datatypes/AggregationType;

    const-class v1, Landroid/health/connect/datatypes/units/TemperatureDelta;

    const/16 v2, 0x55

    const/4 v5, 0x1

    invoke-direct {v0, v2, v5, v4, v1}, Landroid/health/connect/datatypes/AggregationType;-><init>(IIILjava/lang/Class;)V

    sput-object v0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_MIN:Landroid/health/connect/datatypes/AggregationType;

    .line 98
    new-instance v0, Landroid/health/connect/datatypes/AggregationType;

    const-class v1, Landroid/health/connect/datatypes/units/TemperatureDelta;

    const/16 v2, 0x56

    const/4 v6, 0x0

    invoke-direct {v0, v2, v6, v4, v1}, Landroid/health/connect/datatypes/AggregationType;-><init>(IIILjava/lang/Class;)V

    sput-object v0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_MAX:Landroid/health/connect/datatypes/AggregationType;

    .line 305
    nop

    .line 307
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 308
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 309
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 310
    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 306
    invoke-static {v0, v1, v2, v3}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->VALID_MEASUREMENT_LOCATIONS:Ljava/util/Set;

    .line 305
    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Temperature;Ljava/util/List;IZ)V
    .registers 20
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "baseline"    # Landroid/health/connect/datatypes/units/Temperature;
    .param p8, "measurementLocation"    # I
    .param p9, "skipValidation"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/Metadata;",
            "Ljava/time/Instant;",
            "Ljava/time/ZoneOffset;",
            "Ljava/time/Instant;",
            "Ljava/time/ZoneOffset;",
            "Landroid/health/connect/datatypes/units/Temperature;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;",
            ">;IZ)V"
        }
    .end annotation

    .line 130
    .local p7, "deltas":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;>;"
    move-object/from16 v8, p6

    move/from16 v9, p8

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p9

    invoke-direct/range {v0 .. v7}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 138
    if-nez p9, :cond_41

    .line 139
    if-eqz v8, :cond_21

    .line 140
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Temperature;->getInCelsius()D

    move-result-wide v1

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    const-string v7, "temperature"

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v7}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 142
    :cond_21
    sget-object v1, Landroid/health/connect/datatypes/SkinTemperatureRecord;->VALID_MEASUREMENT_LOCATIONS:Ljava/util/Set;

    const-class v2, Landroid/health/connect/datatypes/SkinTemperatureRecord$SkinTemperatureMeasurementLocation;

    .line 145
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 142
    invoke-static {v9, v1, v2}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 146
    nop

    .line 147
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 146
    invoke-static {p2, p4, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateSampleStartAndEndTime(Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)V

    .line 149
    :cond_41
    iput-object v8, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    .line 150
    nop

    .line 152
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda1;-><init>()V

    .line 153
    invoke-static {v3}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 154
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 151
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mDeltas:Ljava/util/List;

    .line 155
    iput v9, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mMeasurementLocation:I

    .line 156
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Temperature;Ljava/util/List;IZLandroid/health/connect/datatypes/SkinTemperatureRecord-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/health/connect/datatypes/SkinTemperatureRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Temperature;Ljava/util/List;IZ)V

    return-void
.end method

.method static synthetic blacklist lambda$toRecordInternal$0(Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    .registers 6
    .param p0, "delta"    # Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;

    .line 213
    new-instance v0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 215
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;->getDelta()Landroid/health/connect/datatypes/units/TemperatureDelta;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/TemperatureDelta;->getInCelsius()D

    move-result-wide v1

    .line 216
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;->getTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;-><init>(DJ)V

    .line 213
    return-object v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "object"    # Ljava/lang/Object;

    .line 190
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 191
    :cond_4
    instance-of v0, p1, Landroid/health/connect/datatypes/SkinTemperatureRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_3a

    move-object v0, p1

    check-cast v0, Landroid/health/connect/datatypes/SkinTemperatureRecord;

    .line 192
    .local v0, "that":Landroid/health/connect/datatypes/SkinTemperatureRecord;
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    return v1

    .line 193
    :cond_13
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getBaseline()Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v2

    invoke-virtual {v0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getBaseline()Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 194
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getMeasurementLocation()I

    move-result v2

    invoke-virtual {v0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getMeasurementLocation()I

    move-result v3

    if-eq v2, v3, :cond_2c

    goto :goto_39

    .line 195
    :cond_2c
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getDeltas()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getDeltas()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 194
    :cond_39
    :goto_39
    return v1

    .line 191
    .end local v0    # "that":Landroid/health/connect/datatypes/SkinTemperatureRecord;
    :cond_3a
    return v1
.end method

.method public whitelist getBaseline()Landroid/health/connect/datatypes/units/Temperature;
    .registers 2

    .line 163
    iget-object v0, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    return-object v0
.end method

.method public whitelist getDeltas()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;",
            ">;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mDeltas:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getMeasurementLocation()I
    .registers 2

    .line 179
    iget v0, p0, Landroid/health/connect/datatypes/SkinTemperatureRecord;->mMeasurementLocation:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 203
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getBaseline()Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getDeltas()Ljava/util/List;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 54
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
    .registers 4

    .line 209
    nop

    .line 210
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getDeltas()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$$ExternalSyntheticLambda0;-><init>()V

    .line 211
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 217
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 218
    .local v0, "deltaSamples":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;>;"
    new-instance v1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;-><init>(Ljava/util/Set;)V

    .line 220
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 221
    .local v1, "recordInternal":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getMeasurementLocation()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 223
    invoke-virtual {p0}, Landroid/health/connect/datatypes/SkinTemperatureRecord;->getBaseline()Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v2

    .line 224
    .local v2, "baseline":Landroid/health/connect/datatypes/units/Temperature;
    if-eqz v2, :cond_3b

    .line 225
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setBaseline(Landroid/health/connect/datatypes/units/Temperature;)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 227
    :cond_3b
    invoke-virtual {v1, p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 229
    return-object v1
.end method
