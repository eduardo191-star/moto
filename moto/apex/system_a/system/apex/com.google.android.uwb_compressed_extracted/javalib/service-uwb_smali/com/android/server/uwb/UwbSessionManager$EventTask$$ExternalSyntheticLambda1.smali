.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public final synthetic f$5:Lcom/android/x/uwb/com/google/uwb/support/base/Params;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$2:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    iput-object p4, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    iput-object p6, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$5:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$2:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    iget-object v5, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;->f$5:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    invoke-static/range {v0 .. v5}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->$r8$lambda$8IRBYQzy6Zz3iD_lZY6jEkNJnKg(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
