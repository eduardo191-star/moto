.class Lcom/android/server/wifi/SoftApManager$3;
.super Ljava/lang/Object;
.source "SoftApManager.java"

# interfaces
.implements Lcom/android/server/wifi/coex/CoexManager$CoexListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SoftApManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SoftApManager;)V
    .registers 2

    .line 477
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$3;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCoexUnsafeChannelsChanged()V
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$3;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 483
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$3;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-result-object p0

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method
