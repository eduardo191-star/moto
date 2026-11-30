.class Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats$1;
.super Ljava/lang/Object;
.source "StaLinkLayerIfaceContentionTimeStats.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;
    .registers 2

    .line 35
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;-><init>()V

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;
    .registers 2

    .line 41
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    move-result-object p0

    return-object p0
.end method
