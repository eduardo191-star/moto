.class Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;
.super Ljava/lang/Object;
.source "VcnNetworkProvider.java"

# interfaces
.implements Landroid/net/NetworkProvider$NetworkOfferCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->register()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;)V
    .registers 2

    .line 103
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->-$$Nest$mhandleNetworkRequested(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 111
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->-$$Nest$mhandleNetworkRequestWithdrawn(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Landroid/net/NetworkRequest;)V

    return-void
.end method
