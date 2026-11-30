.class public final synthetic Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iput-object p2, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;

    check-cast p1, Landroid/net/connectivity/android/net/INetworkStackConnector;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->$r8$lambda$e_x7nnsNdZO087TS4TsCwr1RbgQ(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;Landroid/net/connectivity/android/net/INetworkStackConnector;)V

    return-void
.end method
