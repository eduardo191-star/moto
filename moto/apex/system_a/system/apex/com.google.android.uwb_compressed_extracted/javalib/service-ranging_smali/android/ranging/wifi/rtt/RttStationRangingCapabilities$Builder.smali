.class public Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"


# instance fields
.field private mNumSupportedBands:I

.field private mSupportedSecurity:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmNumSupportedBands(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedSecurity(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 101
    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    const/4 v0, 0x0

    .line 102
    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 3

    .line 124
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V

    return-object v0
.end method

.method public setNumSupportedBands(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
    .registers 2

    .line 106
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    return-object p0
.end method

.method public setSupportedSecurity(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
    .registers 2

    .line 112
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    return-object p0
.end method
