.class public final Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
.super Ljava/lang/Object;
.source "NicotineIntakeRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/NicotineIntakeRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mEndTime:Ljava/time/Instant;

.field private blacklist mEndZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private blacklist mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

.field private final blacklist mNicotineIntakeType:I

.field private final blacklist mQuantity:I

.field private final blacklist mStartTime:Ljava/time/Instant;

.field private blacklist mStartZoneOffset:Ljava/time/ZoneOffset;


# direct methods
.method public constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;II)V
    .registers 7
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "endTime"    # Ljava/time/Instant;
    .param p4, "quantity"    # I
    .param p5, "nicotineIntakeType"    # I

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/Metadata;

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 180
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/Instant;

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 181
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/Instant;

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 182
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 183
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 184
    iput p4, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mQuantity:I

    .line 185
    iput p5, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mNicotineIntakeType:I

    .line 186
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/health/connect/datatypes/NicotineIntakeRecord;
    .registers 2

    .line 239
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->build(Z)Landroid/health/connect/datatypes/NicotineIntakeRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist build(Z)Landroid/health/connect/datatypes/NicotineIntakeRecord;
    .registers 13
    .param p1, "skipValidation"    # Z

    .line 224
    new-instance v0, Landroid/health/connect/datatypes/NicotineIntakeRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    iget v7, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mQuantity:I

    iget v8, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mNicotineIntakeType:I

    const/4 v10, 0x0

    move v9, p1

    .end local p1    # "skipValidation":Z
    .local v9, "skipValidation":Z
    invoke-direct/range {v0 .. v10}, Landroid/health/connect/datatypes/NicotineIntakeRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Mass;IIZLandroid/health/connect/datatypes/NicotineIntakeRecord-IA;)V

    return-object v0
.end method

.method public blacklist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
    .registers 3
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 206
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/ZoneOffset;

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 207
    return-object p0
.end method

.method public blacklist setNicotineIntake(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
    .registers 2
    .param p1, "nicotineIntake"    # Landroid/health/connect/datatypes/units/Mass;

    .line 217
    iput-object p1, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mNicotineIntake:Landroid/health/connect/datatypes/units/Mass;

    .line 218
    return-object p0
.end method

.method public blacklist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
    .registers 3
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 195
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/ZoneOffset;

    iput-object v0, p0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 196
    return-object p0
.end method
