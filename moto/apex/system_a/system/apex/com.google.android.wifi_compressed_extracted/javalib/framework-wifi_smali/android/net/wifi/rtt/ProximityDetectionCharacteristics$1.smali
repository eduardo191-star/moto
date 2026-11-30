.class Landroid/net/wifi/rtt/ProximityDetectionCharacteristics$1;
.super Ljava/lang/Object;
.source "ProximityDetectionCharacteristics.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 57
    new-instance v0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;-><init>(Landroid/os/Parcel;Landroid/net/wifi/rtt/ProximityDetectionCharacteristics-IA;)V

    return-object v0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    .registers 3
    .param p1, "size"    # I

    .line 62
    new-array v0, p1, [Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics$1;->newArray(I)[Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object p1

    return-object p1
.end method
