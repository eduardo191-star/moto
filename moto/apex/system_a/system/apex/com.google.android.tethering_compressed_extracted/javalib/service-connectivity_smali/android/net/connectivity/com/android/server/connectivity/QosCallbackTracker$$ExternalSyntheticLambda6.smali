.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;->f$1:I

    return-void
.end method


# virtual methods
.method public final execute(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda6;->f$1:I

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->$r8$lambda$X4aIASu08Iwgw2VKo9s96__KNko(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILandroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V

    return-void
.end method
