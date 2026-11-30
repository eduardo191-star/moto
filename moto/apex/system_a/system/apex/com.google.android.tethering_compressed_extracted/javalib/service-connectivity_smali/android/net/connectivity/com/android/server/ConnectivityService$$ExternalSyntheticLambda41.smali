.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Landroid/net/RouteInfo;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$JrLrAh752lGkh-2ZMDgeSbosRKo(Landroid/net/RouteInfo;)Landroid/net/RouteInfo$RouteKey;

    move-result-object p0

    return-object p0
.end method
