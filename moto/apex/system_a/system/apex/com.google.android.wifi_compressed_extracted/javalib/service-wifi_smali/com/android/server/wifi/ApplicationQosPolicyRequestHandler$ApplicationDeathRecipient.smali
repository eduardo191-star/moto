.class Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;


# direct methods
.method public static synthetic $r8$lambda$ydTgbw_4XCHnbuMcCbjcyJ8cRPo(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->lambda$binderDied$0(Landroid/os/IBinder;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)V
    .registers 2

    .line 226
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)V

    return-void
.end method

.method private synthetic lambda$binderDied$0(Landroid/os/IBinder;)V
    .registers 5

    .line 234
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmApplicationBinderToUidMap(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Application binder died. who="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ApplicationQosPolicyRequestHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_2a

    return-void

    .line 243
    :cond_2a
    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmApplicationBinderToUidMap(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    iget-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmApplicationUidToBinderMap(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRemoveAllRequest(I)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 0
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 4

    .line 233
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;Landroid/os/IBinder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
