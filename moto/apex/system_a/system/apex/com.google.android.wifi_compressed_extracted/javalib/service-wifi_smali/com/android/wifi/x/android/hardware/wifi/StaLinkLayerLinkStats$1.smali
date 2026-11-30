.class Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats$1;
.super Ljava/lang/Object;
.source "StaLinkLayerLinkStats.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;
    .registers 2

    .line 76
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;-><init>()V

    .line 77
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 73
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;
    .registers 2

    .line 82
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 73
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;

    move-result-object p0

    return-object p0
.end method
