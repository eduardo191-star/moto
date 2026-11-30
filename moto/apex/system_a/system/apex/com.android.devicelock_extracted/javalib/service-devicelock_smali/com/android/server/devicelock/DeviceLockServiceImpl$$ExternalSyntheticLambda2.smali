.class public final synthetic Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/os/RemoteCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;JLandroid/os/RemoteCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-wide p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$1:J

    iput-object p4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$2:Landroid/os/RemoteCallback;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-wide v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$1:J

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;->f$2:Landroid/os/RemoteCallback;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->$r8$lambda$qd-2zt_yp98_ty5AJZ1s6AgD_HA(Lcom/android/server/devicelock/DeviceLockServiceImpl;JLandroid/os/RemoteCallback;Ljava/lang/Boolean;)V

    return-void
.end method
