.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;IZI)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;

    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$1:I

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$2:Z

    iput p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$1:I

    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$2:Z

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->$r8$lambda$sKGoWWAfVBlARJgP-vk35a8G3AY(Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;IZI)V

    return-void
.end method
