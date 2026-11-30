.class public final Landroid/ranging/RangingMeasurement;
.super Ljava/lang/Object;
.source "RangingMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mConfidence:I

.field private final mError:D

.field private final mMeasurement:D

.field private final mRawConfidence:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 88
    new-instance v0, Landroid/ranging/RangingMeasurement$1;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingMeasurement;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mMeasurement:D

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingMeasurement;->mConfidence:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mError:D

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingMeasurement-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingMeasurement;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/RangingMeasurement$Builder;)V
    .registers 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {p1}, Landroid/ranging/RangingMeasurement$Builder;->-$$Nest$fgetmMeasurement(Landroid/ranging/RangingMeasurement$Builder;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_26

    .line 74
    invoke-static {p1}, Landroid/ranging/RangingMeasurement$Builder;->-$$Nest$fgetmMeasurement(Landroid/ranging/RangingMeasurement$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mMeasurement:D

    .line 75
    invoke-static {p1}, Landroid/ranging/RangingMeasurement$Builder;->-$$Nest$fgetmConfidence(Landroid/ranging/RangingMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingMeasurement;->mConfidence:I

    .line 76
    invoke-static {p1}, Landroid/ranging/RangingMeasurement$Builder;->-$$Nest$fgetmRawConfidence(Landroid/ranging/RangingMeasurement$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    .line 77
    invoke-static {p1}, Landroid/ranging/RangingMeasurement$Builder;->-$$Nest$fgetmError(Landroid/ranging/RangingMeasurement$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingMeasurement;->mError:D

    return-void

    .line 72
    :cond_26
    const-string p0, "Missing required parameter: measurement"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method synthetic constructor <init>(Landroid/ranging/RangingMeasurement$Builder;Landroid/ranging/RangingMeasurement-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingMeasurement;-><init>(Landroid/ranging/RangingMeasurement$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getConfidence()I
    .registers 1

    .line 115
    iget p0, p0, Landroid/ranging/RangingMeasurement;->mConfidence:I

    return p0
.end method

.method public getMeasurement()D
    .registers 3

    .line 106
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mMeasurement:D

    return-wide v0
.end method

.method public getRawConfidence()D
    .registers 3

    .line 135
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    return-wide v0
.end method

.method public hasRawConfidence()Z
    .registers 3

    .line 125
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingMeasurement{mMeasurement="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/ranging/RangingMeasurement;->mMeasurement:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mConfidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/RangingMeasurement;->mConfidence:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRawConfidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingMeasurement;->mError:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 169
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mMeasurement:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 170
    iget p2, p0, Landroid/ranging/RangingMeasurement;->mConfidence:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 171
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mRawConfidence:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 172
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement;->mError:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    return-void
.end method
