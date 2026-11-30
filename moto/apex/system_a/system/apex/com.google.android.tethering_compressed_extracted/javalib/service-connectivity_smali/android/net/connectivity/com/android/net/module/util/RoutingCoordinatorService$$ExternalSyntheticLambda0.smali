.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$3:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$2:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;->f$3:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->$r8$lambda$nHe02Owtb8tggnJfldXiAvlcSR8(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method
