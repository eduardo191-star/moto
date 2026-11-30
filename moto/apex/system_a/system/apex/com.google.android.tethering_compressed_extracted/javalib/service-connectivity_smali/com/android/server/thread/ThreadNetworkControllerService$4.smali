.class Lcom/android/server/thread/ThreadNetworkControllerService$4;
.super Lcom/android/server/thread/openthread/IChannelMasksReceiver$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->newChannelMasksReceiver(Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)Lcom/android/server/thread/openthread/IChannelMasksReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$networkName:Ljava/lang/String;

.field final synthetic val$receiver:Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Ljava/lang/String;Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;)V
    .registers 4

    .line 1102
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$4;->val$networkName:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkControllerService$4;->val$receiver:Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/IChannelMasksReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 3

    .line 1118
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$4;->val$receiver:Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smotErrorToAndroidError(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->onError(ILjava/lang/String;)V

    return-void
.end method

.method public onSuccess(II)V
    .registers 6

    .line 1105
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$4;->val$networkName:Ljava/lang/String;

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    .line 1106
    invoke-static {v0, p1, p2, v1, v2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smcreateRandomizedDataset(Ljava/lang/String;IILjava/util/Random;Ljava/security/SecureRandom;)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object p1

    .line 1113
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$4;->val$receiver:Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->onSuccess(Landroid/net/thread/ActiveOperationalDataset;)V

    return-void
.end method
