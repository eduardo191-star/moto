.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;IZ)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$1:I

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$1:I

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda2;->f$2:Z

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$bA5K9KbJT5WTJCiEk5yBBXkM_zo(Landroid/net/connectivity/com/android/server/ConnectivityService;IZ)V

    return-void
.end method
