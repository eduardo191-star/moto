.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/os/IBinder;

.field public final synthetic f$3:Landroid/net/IIntResultListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$2:Landroid/os/IBinder;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$3:Landroid/net/IIntResultListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$2:Landroid/os/IBinder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;->f$3:Landroid/net/IIntResultListener;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->$r8$lambda$5MOA_opRjGc5gS4FlBUdvTyhncc(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V

    return-void
.end method
