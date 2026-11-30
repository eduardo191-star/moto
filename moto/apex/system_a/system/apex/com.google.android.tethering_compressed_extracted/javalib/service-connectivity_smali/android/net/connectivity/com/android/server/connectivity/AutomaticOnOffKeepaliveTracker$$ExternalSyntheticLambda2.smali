.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->$r8$lambda$nn3fzHM6Lh5gkF1g__mKp-BKd8A(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z

    move-result p0

    return p0
.end method
