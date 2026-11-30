.class public final Landroid/ranging/ble/BleSpecificData$Builder;
.super Ljava/lang/Object;
.source "BleSpecificData.java"


# instance fields
.field private mDelaySpreadMeters:D

.field private mRemoteTxPowerDbm:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/ble/BleSpecificData$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmRemoteTxPowerDbm(Landroid/ranging/ble/BleSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    return p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 127
    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    const/16 v0, 0x7f

    .line 128
    iput v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/ble/BleSpecificData;
    .registers 3

    .line 160
    new-instance v0, Landroid/ranging/ble/BleSpecificData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/ranging/ble/BleSpecificData$Builder;Landroid/ranging/ble/BleSpecificData-IA;)V

    return-object v0
.end method

.method public setDelaySpreadMeters(D)Landroid/ranging/ble/BleSpecificData$Builder;
    .registers 3

    .line 138
    iput-wide p1, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    return-object p0
.end method

.method public setRemoteTxPowerDbm(I)Landroid/ranging/ble/BleSpecificData$Builder;
    .registers 2

    .line 149
    iput p1, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    return-object p0
.end method
