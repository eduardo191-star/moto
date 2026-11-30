.class public final Landroid/ranging/ble/BleSpecificData$Builder;
.super Ljava/lang/Object;
.source "BleSpecificData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/ble/BleSpecificData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDelaySpreadMeters:D

.field private blacklist mRemoteTxPowerDbm:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/ble/BleSpecificData$Builder;)D
    .registers 3

    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRemoteTxPowerDbm(Landroid/ranging/ble/BleSpecificData$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    .line 128
    const/16 v0, 0x7f

    iput v0, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/ble/BleSpecificData;
    .registers 3

    .line 160
    new-instance v0, Landroid/ranging/ble/BleSpecificData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/ranging/ble/BleSpecificData$Builder;Landroid/ranging/ble/BleSpecificData-IA;)V

    return-object v0
.end method

.method public blacklist setDelaySpreadMeters(D)Landroid/ranging/ble/BleSpecificData$Builder;
    .registers 3
    .param p1, "delaySpreadMeters"    # D

    .line 138
    iput-wide p1, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mDelaySpreadMeters:D

    .line 139
    return-object p0
.end method

.method public blacklist setRemoteTxPowerDbm(I)Landroid/ranging/ble/BleSpecificData$Builder;
    .registers 2
    .param p1, "remoteTxPowerDbm"    # I

    .line 149
    iput p1, p0, Landroid/ranging/ble/BleSpecificData$Builder;->mRemoteTxPowerDbm:I

    .line 150
    return-object p0
.end method
