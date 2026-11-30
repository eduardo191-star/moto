.class public final synthetic Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field public final synthetic f$1:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final onDeviceStateRead(Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    invoke-static {v0, v1, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->$r8$lambda$-i-jfOME7KmszCqoXPcWy7nG7cc(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Z)V

    return-void
.end method
