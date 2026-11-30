.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda42;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda42;->f$1:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda42;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda42;->f$1:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$3gelG9VZ7laLikEDrJUzUAR7KVU(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
