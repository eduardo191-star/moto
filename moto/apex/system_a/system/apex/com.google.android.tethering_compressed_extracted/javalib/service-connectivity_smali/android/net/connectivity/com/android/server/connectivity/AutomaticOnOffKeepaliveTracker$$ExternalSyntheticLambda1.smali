.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$$ExternalSyntheticLambda1;->f$1:I

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->$r8$lambda$Ozhpg91W7oUmqMmwbry4sT8mo3A(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;ILandroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Z

    move-result p0

    return p0
.end method
