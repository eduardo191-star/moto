.class public final synthetic Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

.field public final synthetic f$1:Landroid/net/IpPrefix;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;Landroid/net/IpPrefix;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;->f$1:Landroid/net/IpPrefix;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;->f$1:Landroid/net/IpPrefix;

    invoke-static {v0, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->$r8$lambda$H5wTXg-IvH48k7e2XxRR8gDNwdQ(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;Landroid/net/IpPrefix;)V

    return-void
.end method
