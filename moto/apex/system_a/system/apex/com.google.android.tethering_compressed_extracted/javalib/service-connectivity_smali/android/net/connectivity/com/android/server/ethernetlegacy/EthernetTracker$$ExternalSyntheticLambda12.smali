.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Landroid/os/ConditionVariable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;->f$1:Landroid/os/ConditionVariable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;->f$0:Ljava/lang/Runnable;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;->f$1:Landroid/os/ConditionVariable;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->$r8$lambda$ENObbM1fytvxUm8beCrKfvoXdb0(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V

    return-void
.end method
