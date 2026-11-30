.class public final Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;
.super Ljava/lang/Object;
.source "RttStationRangingParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/rtt/RttStationRangingParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mBssid:Ljava/lang/String;

.field private blacklist mChannelWidth:I

.field private blacklist mRangingUpdateRate:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBssid(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mBssid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmChannelWidth(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mChannelWidth:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRangingUpdateRate(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "bssid"    # Ljava/lang/String;

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    const-string v0, ""

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mBssid:Ljava/lang/String;

    .line 123
    const/16 v0, 0xff

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mChannelWidth:I

    .line 124
    const/4 v0, 0x1

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mRangingUpdateRate:I

    .line 134
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    iput-object p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mBssid:Ljava/lang/String;

    .line 136
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/ranging/wifi/rtt/RttStationRangingParams;
    .registers 3

    .line 183
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;Landroid/ranging/wifi/rtt/RttStationRangingParams-IA;)V

    return-object v0
.end method

.method public whitelist setChannelWidth(I)Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;
    .registers 2
    .param p1, "channelWidth"    # I

    .line 154
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mChannelWidth:I

    .line 155
    return-object p0
.end method

.method public whitelist setRangingUpdateRate(I)Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;
    .registers 2
    .param p1, "updateRate"    # I

    .line 171
    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->mRangingUpdateRate:I

    .line 172
    return-object p0
.end method
