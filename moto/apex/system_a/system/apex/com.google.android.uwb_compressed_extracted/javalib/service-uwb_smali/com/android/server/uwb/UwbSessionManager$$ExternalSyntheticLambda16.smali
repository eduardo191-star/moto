.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

.field public final synthetic f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$1:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$1:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;->f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-static {v0, v1, p0}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$_8K9ml9TeBtaDbZkt8usuVKMquY(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
