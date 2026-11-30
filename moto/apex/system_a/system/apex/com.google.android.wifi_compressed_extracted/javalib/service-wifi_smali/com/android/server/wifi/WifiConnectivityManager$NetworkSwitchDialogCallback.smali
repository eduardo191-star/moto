.class Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field mOnSwitchApprovedRunnable:Ljava/lang/Runnable;

.field mOnSwitchRejectedRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 4

    .line 1743
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1744
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchApprovedRunnable:Ljava/lang/Runnable;

    .line 1745
    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchRejectedRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 1

    .line 1765
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchRejectedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 1

    .line 1755
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchRejectedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 1760
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchRejectedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 1

    .line 1750
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;->mOnSwitchApprovedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
