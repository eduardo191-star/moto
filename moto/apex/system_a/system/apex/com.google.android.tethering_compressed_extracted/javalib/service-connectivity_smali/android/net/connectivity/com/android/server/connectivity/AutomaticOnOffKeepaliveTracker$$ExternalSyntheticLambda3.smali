.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda3;->f$0:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda3;->f$0:Landroid/os/IBinder;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->$r8$lambda$8YlklhLZhqryn8dNYpjkibvitZM(Landroid/os/IBinder;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z

    move-result p0

    return p0
.end method
