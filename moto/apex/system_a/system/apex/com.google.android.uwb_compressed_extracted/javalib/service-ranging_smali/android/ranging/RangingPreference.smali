.class public final Landroid/ranging/RangingPreference;
.super Ljava/lang/Object;
.source "RangingPreference.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDeviceRole:I

.field private final mRangingParams:Landroid/ranging/RangingConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 86
    new-instance v0, Landroid/ranging/RangingPreference$1;

    invoke-direct {v0}, Landroid/ranging/RangingPreference$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingPreference;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingPreference;->mDeviceRole:I

    .line 78
    const-class v0, Landroid/ranging/RangingConfig;

    .line 79
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingConfig;

    .line 78
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingConfig;

    iput-object v0, p0, Landroid/ranging/RangingPreference;->mRangingParams:Landroid/ranging/RangingConfig;

    .line 81
    const-class v0, Landroid/ranging/SessionConfig;

    .line 82
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/SessionConfig;

    .line 81
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/SessionConfig;

    iput-object p1, p0, Landroid/ranging/RangingPreference;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingPreference-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingPreference;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDeviceRole()I
    .registers 1

    .line 103
    iget p0, p0, Landroid/ranging/RangingPreference;->mDeviceRole:I

    return p0
.end method

.method public getRangingParams()Landroid/ranging/RangingConfig;
    .registers 1

    .line 113
    iget-object p0, p0, Landroid/ranging/RangingPreference;->mRangingParams:Landroid/ranging/RangingConfig;

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 123
    iget-object p0, p0, Landroid/ranging/RangingPreference;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingPreference{ mDeviceRole="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/RangingPreference;->mDeviceRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingParameters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingPreference;->mRangingParams:Landroid/ranging/RangingConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/RangingPreference;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 133
    iget v0, p0, Landroid/ranging/RangingPreference;->mDeviceRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    iget-object v0, p0, Landroid/ranging/RangingPreference;->mRangingParams:Landroid/ranging/RangingConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 135
    iget-object p0, p0, Landroid/ranging/RangingPreference;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
