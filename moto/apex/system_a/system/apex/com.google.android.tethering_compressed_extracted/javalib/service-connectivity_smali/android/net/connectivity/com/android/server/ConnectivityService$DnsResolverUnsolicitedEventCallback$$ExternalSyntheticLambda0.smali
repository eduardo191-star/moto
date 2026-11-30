.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->$r8$lambda$pdhrbFEPKYqVFL-etc9X6Cjhe6g(Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V

    return-void
.end method
