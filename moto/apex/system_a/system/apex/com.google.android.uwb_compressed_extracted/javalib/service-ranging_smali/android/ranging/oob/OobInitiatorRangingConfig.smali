.class public final Landroid/ranging/oob/OobInitiatorRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "OobInitiatorRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDeviceHandles:Ljava/util/List;

.field private final mRangingIntervalRange:Landroid/util/Range;

.field private final mRangingMode:I

.field private final mRangingTechnologyFilterList:Ljava/util/List;

.field private final mSecurityLevel:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 161
    new-instance v0, Landroid/ranging/oob/OobInitiatorRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/oob/OobInitiatorRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 5

    .line 132
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/ranging/RangingConfig;->setRangingSessionType(I)V

    .line 134
    sget-object v0, Landroid/ranging/oob/DeviceHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mDeviceHandles:Ljava/util/List;

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mSecurityLevel:I

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingMode:I

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    .line 139
    new-instance v2, Landroid/util/Range;

    invoke-direct {v2, v0, v1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    iput-object v2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingTechnologyFilterList:Ljava/util/List;

    .line 141
    const-class p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v0, v1, p0}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/oob/OobInitiatorRangingConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDeviceHandles()Ljava/util/List;
    .registers 1

    .line 181
    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mDeviceHandles:Ljava/util/List;

    return-object p0
.end method

.method public getFastestRangingInterval()Ljava/time/Duration;
    .registers 1

    .line 201
    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    return-object p0
.end method

.method public getRangingIntervalRange()Landroid/util/Range;
    .registers 1

    .line 191
    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    return-object p0
.end method

.method public getRangingMode()I
    .registers 1

    .line 239
    iget p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingMode:I

    return p0
.end method

.method public getRangingTechnologyFilter()Ljava/util/Set;
    .registers 2

    .line 252
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingTechnologyFilterList:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getSecurityLevel()I
    .registers 1

    .line 224
    iget p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mSecurityLevel:I

    return p0
.end method

.method public getSlowestRangingInterval()Ljava/time/Duration;
    .registers 1

    .line 211
    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OobInitiatorRangingConfig{ mDeviceHandles="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mDeviceHandles:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingIntervalRange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSecurityLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mSecurityLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingTechnologyFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingTechnologyFilterList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-super {p0}, Landroid/ranging/RangingConfig;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ",  }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 146
    invoke-virtual {p0}, Landroid/ranging/RangingConfig;->getRangingSessionType()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 147
    iget-object p2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mDeviceHandles:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 148
    iget p2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mSecurityLevel:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 149
    iget p2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingMode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget-object p2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    invoke-virtual {p2}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p2

    check-cast p2, Ljava/time/Duration;

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 151
    iget-object p2, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingIntervalRange:Landroid/util/Range;

    invoke-virtual {p2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p2

    check-cast p2, Ljava/time/Duration;

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 152
    iget-object p0, p0, Landroid/ranging/oob/OobInitiatorRangingConfig;->mRangingTechnologyFilterList:Ljava/util/List;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    return-void
.end method
