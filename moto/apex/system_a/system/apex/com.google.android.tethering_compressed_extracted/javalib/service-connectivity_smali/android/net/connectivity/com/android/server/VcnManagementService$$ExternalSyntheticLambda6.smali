.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

.field public final synthetic f$1:Landroid/os/ParcelUuid;

.field public final synthetic f$2:Landroid/net/vcn/VcnConfig;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$1:Landroid/os/ParcelUuid;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$2:Landroid/net/vcn/VcnConfig;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$1:Landroid/os/ParcelUuid;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;->f$2:Landroid/net/vcn/VcnConfig;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$I57G0PMPXY-od7Dx2oWCpSF0H-4(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    return-void
.end method
