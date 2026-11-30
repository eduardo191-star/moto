.class Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "SupplicantStateTracker.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStateTracker;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStateTracker;)V
    .registers 2

    .line 329
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 332
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mgetTag(Lcom/android/server/wifi/SupplicantStateTracker;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    return-void
.end method
