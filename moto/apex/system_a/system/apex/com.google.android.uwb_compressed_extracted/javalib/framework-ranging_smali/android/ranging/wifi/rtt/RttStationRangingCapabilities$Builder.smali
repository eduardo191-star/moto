.class public Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mNumSupportedBands:I

.field private blacklist mSupportedSecurity:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmNumSupportedBands(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupportedSecurity(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/4 v0, 0x2

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    .line 102
    const/4 v0, 0x0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 3

    .line 124
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V

    return-object v0
.end method

.method public blacklist setNumSupportedBands(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
    .registers 2
    .param p1, "numBands"    # I

    .line 106
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mNumSupportedBands:I

    .line 107
    return-object p0
.end method

.method public blacklist setSupportedSecurity(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
    .registers 2
    .param p1, "security"    # I

    .line 112
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->mSupportedSecurity:I

    .line 113
    return-object p0
.end method
