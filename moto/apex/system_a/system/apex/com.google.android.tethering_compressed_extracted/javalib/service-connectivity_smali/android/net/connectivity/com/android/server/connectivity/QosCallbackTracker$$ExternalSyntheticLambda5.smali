.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$AgentConnectionAction;


# instance fields
.field public final synthetic f$0:Landroid/net/QosSession;

.field public final synthetic f$1:Landroid/telephony/data/NrQosSessionAttributes;


# direct methods
.method public synthetic constructor <init>(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;->f$0:Landroid/net/QosSession;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;->f$1:Landroid/telephony/data/NrQosSessionAttributes;

    return-void
.end method


# virtual methods
.method public final execute(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;->f$0:Landroid/net/QosSession;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda5;->f$1:Landroid/telephony/data/NrQosSessionAttributes;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->$r8$lambda$ncoxawohRTzwPW70Gy7NGFRcW9I(Landroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;Landroid/net/connectivity/com/android/server/connectivity/QosCallbackAgentConnection;)V

    return-void
.end method
