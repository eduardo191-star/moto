.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;


# instance fields
.field public final synthetic f$0:Landroid/net/QosSession;


# direct methods
.method public synthetic constructor <init>(Landroid/net/QosSession;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda4;->f$0:Landroid/net/QosSession;

    return-void
.end method


# virtual methods
.method public final execute(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda4;->f$0:Landroid/net/QosSession;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->$r8$lambda$MR90_XQz4MWTHFS1h2SGdUoYab8(Landroid/net/QosSession;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V

    return-void
.end method
