.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;->f$1:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;->f$1:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->$r8$lambda$DmYZQ6yonqG3DeMxByfvGJsKIQ8(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method
