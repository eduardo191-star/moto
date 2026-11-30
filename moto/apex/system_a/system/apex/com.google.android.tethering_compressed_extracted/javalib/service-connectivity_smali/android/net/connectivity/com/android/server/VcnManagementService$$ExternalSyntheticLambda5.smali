.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

.field public final synthetic f$1:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;->f$1:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;->f$1:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$GissJQxq4n6U7FDuzaNfKU0XsmQ(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    return-void
.end method
