.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;
.super Ljava/lang/Object;
.source "UnderlyingNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CapabilityMatchCriteria"
.end annotation


# instance fields
.field public final capability:I

.field public final matchCriteria:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->capability:I

    .line 166
    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->matchCriteria:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 176
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 180
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;

    .line 181
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->capability:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->capability:I

    if-ne v0, v2, :cond_16

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->matchCriteria:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->matchCriteria:I

    if-ne p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 171
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->capability:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->matchCriteria:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
