.class final Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;
.super Ljava/lang/Object;
.source "RoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ForwardingPair"
.end annotation


# instance fields
.field public final fromIface:Ljava/lang/String;

.field public final toIface:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->fromIface:Ljava/lang/String;

    .line 154
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->toIface:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 160
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 162
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;

    .line 164
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->fromIface:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->fromIface:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->toIface:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->toIface:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 169
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->fromIface:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    .line 170
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;->toIface:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
