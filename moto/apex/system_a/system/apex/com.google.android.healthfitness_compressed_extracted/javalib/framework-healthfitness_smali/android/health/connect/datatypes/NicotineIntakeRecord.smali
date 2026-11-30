.class public final Landroid/health/connect/datatypes/NicotineIntakeRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "NicotineIntakeRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2b
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/NicotineIntakeRecord$NicotineIntakeType;,
        Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
    }
.end annotation


# static fields
.field public static final blacklist NICOTINE_INTAKE_TYPE_CIGARETTE:I = 0x1

.field public static final blacklist NICOTINE_INTAKE_TYPE_VAPE:I

.field private static final blacklist VALID_NICOTINE_INTAKE_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

.field private final blacklist mNicotineIntakeType:I

.field private final blacklist mQuantity:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 52
    nop

    .line 53
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->VALID_NICOTINE_INTAKE_TYPES:Ljava/util/Set;

    .line 52
    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;IIZ)V
    .registers 20
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "nicotineIntake"    # Landroid/health/connect/datatypes/units/Mass;
    .param p7, "quantity"    # I
    .param p8, "nicotineIntakeType"    # I
    .param p9, "skipValidation"    # Z

    .line 82
    move/from16 v0, p7

    move/from16 v1, p8

    const/4 v9, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move/from16 v8, p9

    invoke-direct/range {v2 .. v9}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 90
    if-nez p9, :cond_25

    .line 91
    const/16 v3, 0x64

    const-string v4, "quantity"

    const/4 v5, 0x1

    invoke-static {v0, v5, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(IIILjava/lang/String;)V

    .line 92
    sget-object v3, Landroid/health/connect/datatypes/NicotineIntakeRecord;->VALID_NICOTINE_INTAKE_TYPES:Ljava/util/Set;

    const-class v4, Landroid/health/connect/datatypes/NicotineIntakeRecord$NicotineIntakeType;

    .line 95
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    .line 92
    invoke-static {v1, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 97
    :cond_25
    move-object/from16 v3, p6

    iput-object v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    .line 98
    iput v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    .line 99
    iput v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    .line 100
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;IIZLandroid/health/connect/datatypes/NicotineIntakeRecord-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/health/connect/datatypes/NicotineIntakeRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;IIZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 133
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 134
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/NicotineIntakeRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 135
    :cond_a
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return v2

    .line 136
    :cond_11
    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/NicotineIntakeRecord;

    .line 137
    .local v1, "that":Landroid/health/connect/datatypes/NicotineIntakeRecord;
    iget-object v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    iget-object v4, v1, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    iget v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    iget v4, v1, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    if-ne v3, v4, :cond_2b

    iget v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    iget v4, v1, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    if-ne v3, v4, :cond_2b

    goto :goto_2c

    :cond_2b
    move v0, v2

    :goto_2c
    return v0
.end method

.method public blacklist getNicotineIntake()Landroid/health/connect/datatypes/units/Mass;
    .registers 2

    .line 107
    iget-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    return-object v0
.end method

.method public blacklist getNicotineIntakeType()I
    .registers 2

    .line 122
    iget v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    return v0
.end method

.method public blacklist getQuantity()I
    .registers 2

    .line 114
    iget v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 147
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    iget v2, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
    .registers 4

    .line 246
    new-instance v0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;-><init>()V

    .line 248
    invoke-virtual {p0}, Landroid/health/connect/datatypes/NicotineIntakeRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 250
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 251
    iget v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mQuantity:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setQuantity(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 252
    iget v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntakeType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setNicotineIntakeType(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 254
    iget-object v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    if-eqz v1, :cond_29

    .line 255
    iget-object v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setNicotineIntakeGrams(D)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 258
    :cond_29
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 38
    invoke-virtual {p0}, Landroid/health/connect/datatypes/NicotineIntakeRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    move-result-object v0

    return-object v0
.end method
