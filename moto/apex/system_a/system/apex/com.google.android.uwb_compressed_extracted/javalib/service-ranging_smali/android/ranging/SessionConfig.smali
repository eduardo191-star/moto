.class public final Landroid/ranging/SessionConfig;
.super Ljava/lang/Object;
.source "SessionConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

.field private final mFusionParams:Landroid/ranging/SensorFusionParams;

.field private final mIsAngleOfArrivalNeeded:Z

.field private final mRangingMeasurementsLimit:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Landroid/ranging/SessionConfig$1;

    invoke-direct {v0}, Landroid/ranging/SessionConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/SessionConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const-class v0, Landroid/ranging/SensorFusionParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/SensorFusionParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/SensorFusionParams;

    iput-object v0, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    .line 52
    const-class v0, Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/DataNotificationConfig;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/DataNotificationConfig;

    iput-object v0, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/SessionConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/SessionConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/SessionConfig$Builder;)V
    .registers 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {p1}, Landroid/ranging/SessionConfig$Builder;->-$$Nest$fgetmFusionParams(Landroid/ranging/SessionConfig$Builder;)Landroid/ranging/SensorFusionParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    .line 44
    invoke-static {p1}, Landroid/ranging/SessionConfig$Builder;->-$$Nest$fgetmDataNotificationConfig(Landroid/ranging/SessionConfig$Builder;)Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    .line 45
    invoke-static {p1}, Landroid/ranging/SessionConfig$Builder;->-$$Nest$fgetmIsAngleOfArrivalNeeded(Landroid/ranging/SessionConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    .line 46
    invoke-static {p1}, Landroid/ranging/SessionConfig$Builder;->-$$Nest$fgetmRangingMeasurementsLimit(Landroid/ranging/SessionConfig$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/SessionConfig$Builder;Landroid/ranging/SessionConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/SessionConfig;-><init>(Landroid/ranging/SessionConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 228
    :cond_4
    instance-of v1, p1, Landroid/ranging/SessionConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    check-cast p1, Landroid/ranging/SessionConfig;

    .line 229
    iget-boolean v1, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    iget-boolean v3, p1, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    if-ne v1, v3, :cond_2c

    iget v1, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    iget v3, p1, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    if-ne v1, v3, :cond_2c

    iget-object v1, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    iget-object v3, p1, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    .line 231
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object p0, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    iget-object p1, p1, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    .line 232
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    return v0

    :cond_2c
    return v2
.end method

.method public getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;
    .registers 1

    .line 102
    iget-object p0, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    return-object p0
.end method

.method public getRangingMeasurementsLimit()I
    .registers 1

    .line 117
    iget p0, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    return p0
.end method

.method public getSensorFusionParams()Landroid/ranging/SensorFusionParams;
    .registers 1

    .line 92
    iget-object p0, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 240
    iget-object v0, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    iget-object v1, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    iget-boolean v2, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget p0, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    .line 241
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 240
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isAngleOfArrivalNeeded()Z
    .registers 1

    .line 109
    iget-boolean p0, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SessionConfig{mFusionParams="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDataNotificationConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsAngleOfArrivalNeeded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingMeasurementsLimit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 60
    iget-object v0, p0, Landroid/ranging/SessionConfig;->mFusionParams:Landroid/ranging/SensorFusionParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 61
    iget-object v0, p0, Landroid/ranging/SessionConfig;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 62
    iget-boolean p2, p0, Landroid/ranging/SessionConfig;->mIsAngleOfArrivalNeeded:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 63
    iget p0, p0, Landroid/ranging/SessionConfig;->mRangingMeasurementsLimit:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
