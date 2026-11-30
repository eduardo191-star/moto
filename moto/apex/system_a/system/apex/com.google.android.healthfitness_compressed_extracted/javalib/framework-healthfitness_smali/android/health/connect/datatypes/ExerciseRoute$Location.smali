.class public final Landroid/health/connect/datatypes/ExerciseRoute$Location;
.super Ljava/lang/Object;
.source "ExerciseRoute.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/ExerciseRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Location"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/ExerciseRoute$Location$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/datatypes/ExerciseRoute$Location;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist MAX_LATITUDE:D = 90.0

.field private static final blacklist MAX_LONGITUDE:D = 180.0

.field private static final blacklist MIN_LATITUDE:D = -90.0

.field private static final blacklist MIN_LONGITUDE:D = -180.0


# instance fields
.field private final blacklist mAltitude:Landroid/health/connect/datatypes/units/Length;

.field private final blacklist mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

.field private final blacklist mLatitude:D

.field private final blacklist mLongitude:D

.field private final blacklist mTime:Ljava/time/Instant;

.field private final blacklist mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 124
    new-instance v0, Landroid/health/connect/datatypes/ExerciseRoute$Location$1;

    invoke-direct {v0}, Landroid/health/connect/datatypes/ExerciseRoute$Location$1;-><init>()V

    sput-object v0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/time/Instant;DDLandroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;Z)V
    .registers 19
    .param p1, "time"    # Ljava/time/Instant;
    .param p2, "latitude"    # D
    .param p4, "longitude"    # D
    .param p6, "horizontalAccuracy"    # Landroid/health/connect/datatypes/units/Length;
    .param p7, "verticalAccuracy"    # Landroid/health/connect/datatypes/units/Length;
    .param p8, "altitude"    # Landroid/health/connect/datatypes/units/Length;
    .param p9, "skipValidation"    # Z

    .line 174
    move-object v0, p6

    move-object/from16 v1, p7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    if-nez p9, :cond_4d

    .line 178
    const-wide v6, 0x4056800000000000L    # 90.0

    const-string v8, "Latitude"

    const-wide v4, -0x3fa9800000000000L    # -90.0

    move-wide v2, p2

    invoke-static/range {v2 .. v8}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 179
    const-wide v6, 0x4066800000000000L    # 180.0

    const-string v8, "Longitude"

    const-wide v4, -0x3f99800000000000L    # -180.0

    move-wide v2, p4

    invoke-static/range {v2 .. v8}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 182
    if-eqz v0, :cond_37

    .line 183
    nop

    .line 184
    invoke-virtual {p6}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v2

    .line 183
    const-string v4, "Horizontal accuracy"

    invoke-static {v2, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireNonNegative(DLjava/lang/String;)V

    .line 187
    :cond_37
    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpg-double v2, v2, v4

    if-gez v2, :cond_4d

    .line 188
    nop

    .line 189
    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v2

    .line 188
    const-string v4, "Vertical accuracy"

    invoke-static {v2, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireNonNegative(DLjava/lang/String;)V

    .line 193
    :cond_4d
    iput-object p1, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mTime:Ljava/time/Instant;

    .line 194
    iput-wide p2, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLatitude:D

    .line 195
    iput-wide p4, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLongitude:D

    .line 196
    iput-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

    .line 197
    iput-object v1, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;

    .line 198
    move-object/from16 v7, p8

    iput-object v7, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mAltitude:Landroid/health/connect/datatypes/units/Length;

    .line 199
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/time/Instant;DDLandroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;ZLandroid/health/connect/datatypes/ExerciseRoute-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/health/connect/datatypes/ExerciseRoute$Location;-><init>(Ljava/time/Instant;DDLandroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;Landroid/health/connect/datatypes/units/Length;Z)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 292
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 269
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 270
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/ExerciseRoute$Location;

    const/4 v2, 0x0

    if-eqz v1, :cond_5f

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/ExerciseRoute$Location;

    .line 271
    .local v1, "that":Landroid/health/connect/datatypes/ExerciseRoute$Location;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getAltitude()Landroid/health/connect/datatypes/units/Length;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getAltitude()Landroid/health/connect/datatypes/units/Length;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 272
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getTime()Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 273
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLatitude()D

    move-result-wide v5

    cmpl-double v3, v3, v5

    if-nez v3, :cond_5d

    .line 274
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLongitude()D

    move-result-wide v5

    cmpl-double v3, v3, v5

    if-nez v3, :cond_5d

    .line 275
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 276
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    goto :goto_5e

    :cond_5d
    move v0, v2

    .line 271
    :goto_5e
    return v0

    .line 270
    .end local v1    # "that":Landroid/health/connect/datatypes/ExerciseRoute$Location;
    :cond_5f
    return v2
.end method

.method public whitelist getAltitude()Landroid/health/connect/datatypes/units/Length;
    .registers 2

    .line 242
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mAltitude:Landroid/health/connect/datatypes/units/Length;

    return-object v0
.end method

.method public whitelist getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;
    .registers 2

    .line 225
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

    return-object v0
.end method

.method public whitelist getLatitude()D
    .registers 3

    .line 216
    iget-wide v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLatitude:D

    return-wide v0
.end method

.method public whitelist getLongitude()D
    .registers 3

    .line 210
    iget-wide v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLongitude:D

    return-wide v0
.end method

.method public whitelist getTime()Ljava/time/Instant;
    .registers 2

    .line 204
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mTime:Ljava/time/Instant;

    return-object v0
.end method

.method public whitelist getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;
    .registers 2

    .line 234
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 7

    .line 281
    nop

    .line 282
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getTime()Ljava/time/Instant;

    move-result-object v0

    .line 283
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 284
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 285
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v3

    .line 286
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v4

    .line 287
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getAltitude()Landroid/health/connect/datatypes/units/Length;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object v0

    .line 281
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toExerciseRouteLocationInternal()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;
    .registers 4

    .line 247
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;-><init>()V

    .line 249
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setTime(J)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    move-result-object v0

    .line 250
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLatitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    move-result-object v0

    .line 251
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLongitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    move-result-object v0

    .line 253
    .local v0, "locationInternal":Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    if-eqz v1, :cond_32

    .line 254
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getHorizontalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setHorizontalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 257
    :cond_32
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    if-eqz v1, :cond_43

    .line 258
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getVerticalAccuracy()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setVerticalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 261
    :cond_43
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getAltitude()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    if-eqz v1, :cond_54

    .line 262
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseRoute$Location;->getAltitude()Landroid/health/connect/datatypes/units/Length;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setAltitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 264
    :cond_54
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 8
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 297
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mTime:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 298
    iget-wide v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLatitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 299
    iget-wide v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mLongitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 300
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    move v0, v1

    goto :goto_1c

    :cond_1b
    move v0, v2

    :goto_1c
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 301
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

    if-eqz v0, :cond_2c

    .line 302
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mHorizontalAccuracy:Landroid/health/connect/datatypes/units/Length;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/os/Parcel;->writeDouble(D)V

    .line 304
    :cond_2c
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;

    if-eqz v0, :cond_32

    move v0, v1

    goto :goto_33

    :cond_32
    move v0, v2

    :goto_33
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 305
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;

    if-eqz v0, :cond_43

    .line 306
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mVerticalAccuracy:Landroid/health/connect/datatypes/units/Length;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/os/Parcel;->writeDouble(D)V

    .line 308
    :cond_43
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mAltitude:Landroid/health/connect/datatypes/units/Length;

    if-eqz v0, :cond_48

    goto :goto_49

    :cond_48
    move v1, v2

    :goto_49
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 309
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mAltitude:Landroid/health/connect/datatypes/units/Length;

    if-eqz v0, :cond_59

    .line 310
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseRoute$Location;->mAltitude:Landroid/health/connect/datatypes/units/Length;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 312
    :cond_59
    return-void
.end method
