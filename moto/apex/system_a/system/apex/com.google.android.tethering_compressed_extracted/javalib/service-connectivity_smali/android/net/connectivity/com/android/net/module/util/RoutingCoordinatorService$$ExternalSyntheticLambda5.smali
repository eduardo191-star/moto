.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

.field public final synthetic f$1:Landroid/net/LinkProperties;

.field public final synthetic f$2:Landroid/net/NetworkCapabilities;

.field public final synthetic f$3:Landroid/net/Network;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$1:Landroid/net/LinkProperties;

    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$2:Landroid/net/NetworkCapabilities;

    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$3:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$1:Landroid/net/LinkProperties;

    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$2:Landroid/net/NetworkCapabilities;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;->f$3:Landroid/net/Network;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->$r8$lambda$E0PBIXyj6oPLkIes67TCh2mGUPI(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V

    return-void
.end method
