.class public final synthetic Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Landroid/os/RemoteCallback;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$1:I

    iput-wide p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$2:J

    iput-object p5, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/os/RemoteCallback;

    iput-object p6, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iput-object p7, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$5:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$1:I

    iget-wide v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$2:J

    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/os/RemoteCallback;

    iget-object v5, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;->f$5:Landroid/os/UserHandle;

    move-object v7, p1

    check-cast v7, Ljava/lang/Boolean;

    invoke-static/range {v0 .. v7}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->$r8$lambda$GSgzBnKfJu4BUx47wyynKkDcQOQ(Lcom/android/server/devicelock/DeviceLockServiceImpl;IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/Boolean;)V

    return-void
.end method
