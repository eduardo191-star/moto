.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$1:I

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$3:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$1:I

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda8;->f$3:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->$r8$lambda$tXnBcWbnBmfMONwMMwbFHYXYcbc(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;ILjava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;)V

    return-void
.end method
