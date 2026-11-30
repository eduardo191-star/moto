.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;

.field public final synthetic f$1:Landroid/os/ParcelUuid;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/vcn/Vcn;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$1:Landroid/os/ParcelUuid;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$2:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$1:Landroid/os/ParcelUuid;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;->f$2:Landroid/net/connectivity/com/android/server/vcn/Vcn;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->$r8$lambda$I1f_9QY0_YDELMJGksjhgW5a0YU(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V

    return-void
.end method
