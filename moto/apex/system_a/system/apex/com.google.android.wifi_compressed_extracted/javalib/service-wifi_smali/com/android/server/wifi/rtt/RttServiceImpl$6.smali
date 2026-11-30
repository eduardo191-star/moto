.class Lcom/android/server/wifi/rtt/RttServiceImpl$6;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

.field final synthetic val$binder:Landroid/os/IBinder;

.field final synthetic val$uid:I


# direct methods
.method public static synthetic $r8$lambda$Iff8YmR-QTr3oVUyQtIzbSY2MfM(Lcom/android/server/wifi/rtt/RttServiceImpl$6;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->lambda$binderDied$0(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;ILandroid/os/IBinder;)V
    .registers 4

    .line 795
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->val$uid:I

    iput-object p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->val$binder:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$binderDied$0(I)V
    .registers 3

    .line 802
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttServiceSynchronized(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mcleanUpClientRequests(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILandroid/os/WorkSource;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 798
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "binderDied: uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->val$uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RttServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->val$binder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 801
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttServiceSynchronized(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$6;->val$uid:I

    new-instance v2, Lcom/android/server/wifi/rtt/RttServiceImpl$6$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$6$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl$6;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
