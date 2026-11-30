.class public final Landroid/ranging/SensorFusionParams;
.super Ljava/lang/Object;
.source "SensorFusionParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mSensorFusionEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Landroid/ranging/SensorFusionParams$1;

    invoke-direct {v0}, Landroid/ranging/SensorFusionParams$1;-><init>()V

    sput-object v0, Landroid/ranging/SensorFusionParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/SensorFusionParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/SensorFusionParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/SensorFusionParams$Builder;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {p1}, Landroid/ranging/SensorFusionParams$Builder;->-$$Nest$fgetmSensorFusionEnabled(Landroid/ranging/SensorFusionParams$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/SensorFusionParams$Builder;Landroid/ranging/SensorFusionParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/SensorFusionParams;-><init>(Landroid/ranging/SensorFusionParams$Builder;)V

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
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 123
    :cond_4
    instance-of v1, p1, Landroid/ranging/SensorFusionParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    check-cast p1, Landroid/ranging/SensorFusionParams;

    .line 124
    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    iget-boolean p1, p1, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    if-ne p0, p1, :cond_12

    return v0

    :cond_12
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 132
    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    return p0
.end method

.method public isSensorFusionEnabled()Z
    .registers 1

    .line 50
    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SensorFusionParams{ mSensorFusionEnabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 61
    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams;->mSensorFusionEnabled:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    return-void
.end method
