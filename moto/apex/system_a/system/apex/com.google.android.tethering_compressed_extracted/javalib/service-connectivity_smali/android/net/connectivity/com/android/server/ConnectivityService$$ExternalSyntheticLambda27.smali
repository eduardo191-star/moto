.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$1:I

    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$2:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$1:I

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda27;->f$2:I

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$gKuLEeDQikGEZWXYmYb5ra31qys(Landroid/net/connectivity/com/android/server/ConnectivityService;IILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
