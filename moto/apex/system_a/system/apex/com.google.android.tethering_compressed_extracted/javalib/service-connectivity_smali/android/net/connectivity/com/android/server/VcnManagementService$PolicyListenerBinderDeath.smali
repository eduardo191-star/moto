.class Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;
.super Ljava/lang/Object;
.source "VcnManagementService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PolicyListenerBinderDeath"
.end annotation


# instance fields
.field private final mListener:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->mListener:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 3

    .line 980
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 981
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->mListener:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 986
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app died without removing VcnUnderlyingNetworkPolicyListener"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 987
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->mListener:Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->removeVcnUnderlyingNetworkPolicyListener(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    return-void
.end method
