.class public final synthetic Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field public final synthetic f$1:Landroid/os/UserHandle;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/os/UserHandle;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->$r8$lambda$mUWnLTVePY2FYV4Kw-ABN1awRhg(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method
