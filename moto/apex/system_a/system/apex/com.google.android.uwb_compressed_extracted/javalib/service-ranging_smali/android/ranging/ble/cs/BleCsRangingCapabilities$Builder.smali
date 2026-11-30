.class public final Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "BleCsRangingCapabilities.java"


# instance fields
.field private mBluetoothAddress:Ljava/lang/String;

.field private mSupportedSecurityLevels:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBluetoothAddress(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->mBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedSecurityLevels(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->mSupportedSecurityLevels:Ljava/util/List;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/ble/cs/BleCsRangingCapabilities;
    .registers 3

    .line 186
    new-instance v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;-><init>(Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;Landroid/ranging/ble/cs/BleCsRangingCapabilities-IA;)V

    return-object v0
.end method

.method public setBluetoothAddress(Ljava/lang/String;)Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;
    .registers 2

    .line 175
    iput-object p1, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->mBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method public setSupportedSecurityLevels(Ljava/util/List;)Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;
    .registers 2

    .line 163
    iput-object p1, p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->mSupportedSecurityLevels:Ljava/util/List;

    return-object p0
.end method
