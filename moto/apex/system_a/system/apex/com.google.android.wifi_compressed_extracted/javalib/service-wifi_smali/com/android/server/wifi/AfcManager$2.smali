.class Lcom/android/server/wifi/AfcManager$2;
.super Ljava/lang/Object;
.source "AfcManager.java"

# interfaces
.implements Lcom/android/server/wifi/AfcClient$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AfcManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/AfcManager;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager$2;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 4

    .line 110
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Reason Code: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Description: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAfcManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResult(Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V
    .registers 5

    .line 91
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager$2;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/AfcManager;->-$$Nest$fputmLatestAfcServerResponse(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/AfcServerResponse;)V

    .line 92
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager$2;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-static {v0, p2}, Lcom/android/server/wifi/AfcManager;->-$$Nest$fputmLastAfcLocationInSuccessfulQuery(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/AfcLocation;)V

    .line 94
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager$2;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-static {p2}, Lcom/android/server/wifi/AfcManager;->-$$Nest$fgetmLatestAfcServerResponse(Lcom/android/server/wifi/AfcManager;)Lcom/android/server/wifi/AfcServerResponse;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/android/server/wifi/AfcServerResponse;->getAfcChannelAllowance()Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    move-result-object v0

    .line 94
    invoke-static {p2, v0}, Lcom/android/server/wifi/AfcManager;->-$$Nest$msetAfcChannelAllowance(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p2

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager$2;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-static {p0}, Lcom/android/server/wifi/AfcManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/AfcManager;)Z

    move-result p0

    const-string v0, "WifiAfcManager"

    if-eqz p0, :cond_33

    .line 98
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "The AFC Client Query was successful and had the response:\n"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    if-nez p2, :cond_3a

    .line 103
    const-string p0, "The AFC allowed channels and frequencies were not set successfully in the driver."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a
    return-void
.end method
