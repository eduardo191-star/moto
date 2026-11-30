.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    iput p3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$1:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;->f$2:I

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$Nn-EFc3yeIpc2sqtWhJ17bf34MA(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V

    return-void
.end method
