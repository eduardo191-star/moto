.class Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"

# interfaces
.implements Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;


# direct methods
.method public static synthetic $r8$lambda$VFuMArhZId6X9Bleye5_iuTXW30(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->lambda$onApResponse$0(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)V
    .registers 2

    .line 201
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)V

    return-void
.end method

.method private synthetic lambda$onApResponse$0(Ljava/lang/String;Ljava/util/List;)V
    .registers 5

    .line 206
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->logApCallbackMockable(Ljava/lang/String;Ljava/util/List;)V

    .line 207
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmPendingCallbacks(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    .line 208
    const-string v1, "ApplicationQosPolicyRequestHandler"

    if-nez v0, :cond_1b

    .line 209
    const-string p0, "Callback was not expected on this interface"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 213
    :cond_1b
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;->matchesResults(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 215
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Callback was unsolicited. statusList: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 219
    :cond_33
    const-string p2, "Expected callback was received"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmPendingCallbacks(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$mprocessNextRequestIfPossible(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onApResponse(Ljava/lang/String;Ljava/util/List;)V
    .registers 5

    .line 205
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->this$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
