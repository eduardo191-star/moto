.class Lcom/android/server/wifi/WifiShellCommand$11;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 1853
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$11;->val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 2

    .line 1871
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$11;->val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    const-string v0, "Dialog was cancelled."

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 2

    .line 1861
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$11;->val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    const-string v0, "Negative button was clicked."

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 2

    .line 1866
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$11;->val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    const-string v0, "Neutral button was clicked."

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 2

    .line 1856
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$11;->val$legacyDialogQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    const-string v0, "Positive button was clicked."

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
