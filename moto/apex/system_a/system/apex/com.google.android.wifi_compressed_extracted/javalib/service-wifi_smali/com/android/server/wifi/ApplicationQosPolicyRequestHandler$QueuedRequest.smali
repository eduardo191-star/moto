.class Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"


# instance fields
.field public final binder:Landroid/os/IBinder;

.field public final callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

.field public initialStatusList:Ljava/util/List;

.field public final policiesToAdd:Ljava/util/List;

.field public final policyIdsToRemove:Ljava/util/List;

.field public processedOnAnyIface:Z

.field public final requestType:I

.field public final requesterUid:I

.field public virtualPolicyIdsToRemove:Ljava/util/List;


# direct methods
.method constructor <init>(ILjava/util/List;Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V
    .registers 7

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requestType:I

    .line 111
    iput-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    .line 112
    iput-object p3, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policyIdsToRemove:Ljava/util/List;

    .line 113
    new-instance p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    invoke-direct {p1, p4}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;-><init>(Landroid/net/wifi/IListListener;)V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    .line 114
    iput-object p5, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->binder:Landroid/os/IBinder;

    .line 115
    iput p6, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    const/4 p1, 0x0

    .line 116
    iput-boolean p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->processedOnAnyIface:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{requestType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requestType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", policiesToAdd: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", policyIdsToRemove: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policyIdsToRemove:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", callback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", binder: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->binder:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", requesterUid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", processedOnAnyIface: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->processedOnAnyIface:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", initialStatusList: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->initialStatusList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", virtualPolicyIdsToRemove: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->virtualPolicyIdsToRemove:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
