.class public final Landroid/ranging/ble/cs/BleCsRangingParams$Builder;
.super Ljava/lang/Object;
.source "BleCsRangingParams.java"


# instance fields
.field private mLocationType:I

.field private mPeerBluetoothAddress:Ljava/lang/String;

.field private mRangingUpdateRate:I

.field private mSecurityLevel:I

.field private mSightType:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmLocationType(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mLocationType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerBluetoothAddress(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mPeerBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingUpdateRate(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSecurityLevel(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSecurityLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSightType(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSightType:I

    return p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 195
    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mRangingUpdateRate:I

    const/4 v1, 0x0

    .line 197
    iput v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSightType:I

    .line 199
    iput v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mLocationType:I

    .line 201
    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSecurityLevel:I

    .line 219
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 224
    iput-object p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mPeerBluetoothAddress:Ljava/lang/String;

    return-void

    .line 221
    :cond_19
    const-string p0, "Bluetooth address is not in 00:11:22:33:AA:BB format"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public build()Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 3

    .line 286
    new-instance v0, Landroid/ranging/ble/cs/BleCsRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/ble/cs/BleCsRangingParams;-><init>(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;Landroid/ranging/ble/cs/BleCsRangingParams-IA;)V

    return-object v0
.end method

.method public setLocationType(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;
    .registers 2

    .line 262
    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mLocationType:I

    return-object p0
.end method

.method public setRangingUpdateRate(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;
    .registers 2

    .line 236
    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mRangingUpdateRate:I

    return-object p0
.end method

.method public setSecurityLevel(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;
    .registers 2

    .line 275
    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSecurityLevel:I

    return-object p0
.end method

.method public setSightType(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;
    .registers 2

    .line 249
    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->mSightType:I

    return-object p0
.end method
