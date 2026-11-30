.class public Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "AlcoholConsumptionRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2d
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/AlcoholConsumptionRecord$AlcoholConsumptionBeverageType;,
        Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;,
        Landroid/health/connect/datatypes/AlcoholConsumptionRecord$AlcoholConsumptionTemporalType;
    }
.end annotation


# static fields
.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_ABSINTHE:I = 0xe

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_BEER:I = 0x1

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_BRANDY:I = 0xf

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_CHUHAI:I = 0x11

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_CIDER:I = 0x9

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_COCKTAIL:I = 0x10

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_GIN:I = 0x4

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_HIGHBALL:I = 0x12

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_LAGER:I = 0x8

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_MEAD:I = 0xd

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_OTHER:I = 0x0

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_RUM:I = 0x6

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_SAKE:I = 0xa

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_SHOCHU:I = 0xb

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_SOJU:I = 0xc

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_TEQUILA:I = 0x7

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_VODKA:I = 0x3

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_WHISKEY:I = 0x5

.field public static final whitelist ALCOHOL_CONSUMPTION_BEVERAGE_TYPE_WINE:I = 0x2

.field public static final whitelist RECORD_TEMPORAL_TYPE_INSTANT:I = 0x0

.field public static final whitelist RECORD_TEMPORAL_TYPE_INTERVAL:I = 0x1

.field public static final whitelist RECORD_TEMPORAL_TYPE_LOCAL_DATE:I = 0x2

.field private static final blacklist VALID_ALCOHOL_CONSUMPTION_BEVERAGE_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

.field private final blacklist mBeverageType:I

.field private final blacklist mNotes:Ljava/lang/CharSequence;

.field private final blacklist mServingVolume:Landroid/health/connect/datatypes/units/Volume;

.field private final blacklist mTemporalType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 20

    .line 129
    nop

    .line 131
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 132
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 133
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 134
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 135
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 136
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 137
    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 138
    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 139
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 140
    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 141
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 142
    const/16 v0, 0xb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 143
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 144
    const/16 v0, 0xd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 145
    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 146
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 147
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 148
    const/16 v0, 0x11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    .line 149
    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    filled-new-array/range {v1 .. v19}, [Ljava/lang/Integer;

    move-result-object v0

    .line 130
    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->VALID_ALCOHOL_CONSUMPTION_BEVERAGE_TYPES:Ljava/util/Set;

    .line 129
    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IILandroid/health/connect/datatypes/units/Volume;Landroid/health/connect/datatypes/units/Percentage;Ljava/lang/CharSequence;Z)V
    .registers 30
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "temporalType"    # I
    .param p7, "beverageType"    # I
    .param p8, "servingVolume"    # Landroid/health/connect/datatypes/units/Volume;
    .param p9, "alcoholByVolume"    # Landroid/health/connect/datatypes/units/Percentage;
    .param p10, "notes"    # Ljava/lang/CharSequence;
    .param p11, "skipValidation"    # Z

    .line 168
    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p11

    invoke-direct/range {v0 .. v7}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 177
    if-nez p11, :cond_4f

    .line 179
    if-eqz v9, :cond_35

    .line 180
    invoke-virtual {v9}, Landroid/health/connect/datatypes/units/Volume;->getInLiters()D

    move-result-wide v1

    const-string v3, "servingVolume"

    invoke-static {v1, v2, v3}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requirePositive(DLjava/lang/String;)V

    .line 181
    invoke-virtual {v9}, Landroid/health/connect/datatypes/units/Volume;->getInLiters()D

    move-result-wide v11

    const-wide v15, 0x406fe00000000000L    # 255.0

    const-string v17, "servingVolume"

    const-wide/16 v13, 0x0

    invoke-static/range {v11 .. v17}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 183
    :cond_35
    if-eqz v10, :cond_44

    .line 184
    invoke-virtual {v10}, Landroid/health/connect/datatypes/units/Percentage;->getValue()D

    move-result-wide v1

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    const-string v7, "alcoholByVolume"

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v7}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 186
    :cond_44
    sget-object v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->VALID_ALCOHOL_CONSUMPTION_BEVERAGE_TYPES:Ljava/util/Set;

    const-class v2, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$AlcoholConsumptionBeverageType;

    .line 189
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-static {v8, v1, v2}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 191
    :cond_4f
    move/from16 v1, p6

    iput v1, v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    .line 192
    iput v8, v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    .line 193
    iput-object v9, v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    .line 194
    iput-object v10, v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    .line 195
    move-object/from16 v2, p10

    iput-object v2, v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    .line 196
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IILandroid/health/connect/datatypes/units/Volume;Landroid/health/connect/datatypes/units/Percentage;Ljava/lang/CharSequence;ZLandroid/health/connect/datatypes/AlcoholConsumptionRecord-IA;)V
    .registers 13

    invoke-direct/range {p0 .. p11}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IILandroid/health/connect/datatypes/units/Volume;Landroid/health/connect/datatypes/units/Percentage;Ljava/lang/CharSequence;Z)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 256
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 257
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    const/4 v2, 0x0

    if-eqz v1, :cond_40

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    .line 258
    .local v1, "that":Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    return v2

    .line 259
    :cond_13
    iget v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    iget v4, v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    if-ne v3, v4, :cond_3e

    iget v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    iget v4, v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    if-ne v3, v4, :cond_3e

    iget-object v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    iget-object v4, v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    .line 261
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    iget-object v4, v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    .line 262
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    iget-object v4, v1, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    .line 263
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3e

    goto :goto_3f

    :cond_3e
    move v0, v2

    .line 259
    :goto_3f
    return v0

    .line 257
    .end local v1    # "that":Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
    :cond_40
    return v2
.end method

.method public whitelist getAlcoholByVolume()Landroid/health/connect/datatypes/units/Percentage;
    .registers 2

    .line 239
    iget-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    return-object v0
.end method

.method public whitelist getBeverageType()I
    .registers 2

    .line 222
    iget v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    return v0
.end method

.method public whitelist getDate()Ljava/time/LocalDate;
    .registers 3

    .line 213
    invoke-virtual {p0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->getTemporalType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_18

    .line 214
    invoke-virtual {p0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    return-object v0

    .line 216
    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist getNotes()Ljava/lang/CharSequence;
    .registers 2

    .line 245
    iget-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist getServingVolume()Landroid/health/connect/datatypes/units/Volume;
    .registers 2

    .line 231
    iget-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    return-object v0
.end method

.method public whitelist getTemporalType()I
    .registers 2

    .line 207
    iget v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 268
    nop

    .line 269
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    .line 270
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    .line 271
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    iget-object v5, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    iget-object v6, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 268
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 4

    .line 497
    new-instance v0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;-><init>()V

    .line 499
    invoke-virtual {p0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 501
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 502
    iget v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mTemporalType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 503
    iget v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mBeverageType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setBeverageType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 504
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    if-eqz v1, :cond_29

    .line 505
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Volume;->getInLiters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setServingVolumeLiters(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 507
    :cond_29
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    if-eqz v1, :cond_36

    .line 508
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Percentage;->getValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setAlcoholByVolume(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 510
    :cond_36
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    if-eqz v1, :cond_3f

    .line 511
    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->mNotes:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 513
    :cond_3f
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 50
    invoke-virtual {p0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    move-result-object v0

    return-object v0
.end method
