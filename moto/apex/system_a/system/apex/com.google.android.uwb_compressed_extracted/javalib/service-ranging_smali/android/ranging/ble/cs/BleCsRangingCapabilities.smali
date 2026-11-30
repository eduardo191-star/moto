.class public final Landroid/ranging/ble/cs/BleCsRangingCapabilities;
.super Ljava/lang/Object;
.source "BleCsRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mBluetoothAddress:Ljava/lang/String;

.field private final mSupportedSecurityLevels:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 96
    new-instance v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 5

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mSupportedSecurityLevels:Ljava/util/List;

    .line 91
    const-class v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v0, v2, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/ble/cs/BleCsRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)V
    .registers 3

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->-$$Nest$fgetmSupportedSecurityLevels(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mSupportedSecurityLevels:Ljava/util/List;

    .line 86
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->-$$Nest$fgetmBluetoothAddress(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;Landroid/ranging/ble/cs/BleCsRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;-><init>(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getBluetoothAddress()Ljava/lang/String;
    .registers 1

    .line 118
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getSupportedSecurityLevels()Ljava/util/Set;
    .registers 2

    .line 81
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mSupportedSecurityLevels:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BleCsRangingCapabilities{ mBluetoothAddress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedSecurityLevels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mSupportedSecurityLevels:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 139
    iget-object p2, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mSupportedSecurityLevels:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 140
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
