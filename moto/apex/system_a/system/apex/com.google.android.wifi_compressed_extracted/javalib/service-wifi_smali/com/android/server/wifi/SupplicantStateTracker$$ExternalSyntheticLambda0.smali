.class public final synthetic Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SupplicantStateTracker;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/net/wifi/SupplicantState;

.field public final synthetic f$3:Z

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStateTracker;Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SupplicantStateTracker;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$2:Landroid/net/wifi/SupplicantState;

    iput-boolean p4, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$3:Z

    iput p5, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$4:I

    return-void
.end method


# virtual methods
.method public final send()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SupplicantStateTracker;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$2:Landroid/net/wifi/SupplicantState;

    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$3:Z

    iget p0, p0, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;->f$4:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/SupplicantStateTracker;->$r8$lambda$rZJJo2bG87_tuqtHXnBeWNnuN6U(Lcom/android/server/wifi/SupplicantStateTracker;Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V

    return-void
.end method
