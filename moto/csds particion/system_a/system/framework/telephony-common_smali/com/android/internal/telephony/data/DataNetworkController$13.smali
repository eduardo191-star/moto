.class Lcom/android/internal/telephony/data/DataNetworkController$13;
.super Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;
.source "DataNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/data/DataNetworkController;->setupDataNetwork(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/DataNetworkController;

.field final synthetic blacklist val$dataSetupRetryEntry:Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;


# direct methods
.method public static synthetic blacklist $r8$lambda$UsF-Q6z0GiV7ZZzCjActeCFRAG4(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$13;->lambda$onQosSessionsChanged$0(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zw3_GqO2nnMuCWfAAUDzrfigVRg(Ljava/util/List;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$13;->lambda$onQosSessionsChanged$1(Ljava/util/List;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method constructor blacklist <init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 2905
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->val$dataSetupRetryEntry:Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onQosSessionsChanged$0(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/List;)V
    .registers 2

    .line 2999
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onQosSessionsChanged(Ljava/util/List;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onQosSessionsChanged$1(Ljava/util/List;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 2998
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$13$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$13$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/List;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public blacklist onAttachFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2928
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monAttachNetworkRequestsFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V

    return-void
.end method

.method public blacklist onConnected(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2919
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->val$dataSetupRetryEntry:Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v0, :cond_8

    const/4 v1, 0x3

    .line 2920
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    .line 2922
    :cond_8
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkConnected(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public blacklist onDisconnected(Lcom/android/internal/telephony/data/DataNetwork;II)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2949
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkDisconnected(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;II)V

    return-void
.end method

.method public blacklist onHandoverFailed(Lcom/android/internal/telephony/data/DataNetwork;IJI)V
    .registers 12
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2962
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkHandoverFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;IJI)V

    return-void
.end method

.method public blacklist onHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2955
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public blacklist onLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;I)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2969
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;I)V

    return-void
.end method

.method public blacklist onNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2979
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public blacklist onPcoDataChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2974
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monPcoDataChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public blacklist onQosSessionsChanged(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/QosBearerSession;",
            ">;)V"
        }
    .end annotation

    .line 2997
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$fgetmDataNetworkControllerCallbacks(Lcom/android/internal/telephony/data/DataNetworkController;)Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$13$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$13$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist onRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2990
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    return-void
.end method

.method public blacklist onSetupDataFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 14
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2910
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->val$dataSetupRetryEntry:Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v0, :cond_8

    const/4 v1, 0x2

    .line 2911
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    .line 2913
    :cond_8
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-static/range {v2 .. v7}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkSetupFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    return-void
.end method

.method public blacklist onSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetwork;Z)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2942
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Z)V

    return-void
.end method

.method public blacklist onTrackNetworkUnwanted(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2984
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monTrackNetworkUnwanted(Lcom/android/internal/telephony/data/DataNetworkController;)V

    return-void
.end method

.method public blacklist onValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/net/Uri;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2935
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController$13;->this$0:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->-$$Nest$monDataNetworkValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V

    return-void
.end method
