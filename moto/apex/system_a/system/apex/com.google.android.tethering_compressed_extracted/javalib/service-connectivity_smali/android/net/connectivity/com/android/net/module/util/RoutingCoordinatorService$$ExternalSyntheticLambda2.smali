.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

.field public final synthetic f$1:Landroid/net/Network;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/Network;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;->f$1:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;->f$1:Landroid/net/Network;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->$r8$lambda$stwWttMxyL6FAFM-mLPcYPOiTbI(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/Network;)V

    return-void
.end method
