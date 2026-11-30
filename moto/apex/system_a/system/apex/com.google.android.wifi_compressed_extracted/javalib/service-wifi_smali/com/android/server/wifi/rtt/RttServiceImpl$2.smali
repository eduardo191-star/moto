.class Lcom/android/server/wifi/rtt/RttServiceImpl$2;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$q9YOYaX2IpyJHi6R9nS3azhUXjE(Lcom/android/server/wifi/rtt/RttServiceImpl$2;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->lambda$onRangingResults$0(ILjava/util/List;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onRangingResults$0(ILjava/util/List;)V
    .registers 3

    .line 211
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttServiceSynchronized(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$monRangingResults(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public onRangingResults(ILjava/util/List;)V
    .registers 5

    .line 209
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRangingResults: cmdId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RttServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttServiceSynchronized(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl$2;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
