.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;->f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;->f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$77jzoP6JLVEsXFOeb1I2pl64OSw(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V

    return-void
.end method
