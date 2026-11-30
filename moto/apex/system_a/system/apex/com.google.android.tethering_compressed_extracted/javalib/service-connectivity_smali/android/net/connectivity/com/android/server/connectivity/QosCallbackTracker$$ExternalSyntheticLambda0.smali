.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

.field public final synthetic f$1:Landroid/net/connectivity/android/net/IQosCallback;

.field public final synthetic f$2:Landroid/net/QosFilter;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/IQosCallback;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$2:Landroid/net/QosFilter;

    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$4:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$1:Landroid/net/connectivity/android/net/IQosCallback;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$2:Landroid/net/QosFilter;

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$3:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker$$ExternalSyntheticLambda0;->f$4:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {v0, v1, v2, v3, p0}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->$r8$lambda$OjtIr28ORxNZj0U48gq3KttmNdA(Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/android/net/IQosCallback;Landroid/net/QosFilter;ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method
