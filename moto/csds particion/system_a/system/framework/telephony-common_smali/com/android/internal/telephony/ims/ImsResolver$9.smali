.class Lcom/android/internal/telephony/ims/ImsResolver$9;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "ImsResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/ims/ImsResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/ims/ImsResolver;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/ims/ImsResolver;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1883
    iput-object p1, p0, Lcom/android/internal/telephony/ims/ImsResolver$9;->this$0:Lcom/android/internal/telephony/ims/ImsResolver;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onSubscriptionsChanged()V
    .registers 5

    const/4 v0, 0x0

    .line 1886
    :goto_1
    iget-object v1, p0, Lcom/android/internal/telephony/ims/ImsResolver$9;->this$0:Lcom/android/internal/telephony/ims/ImsResolver;

    invoke-static {v1}, Lcom/android/internal/telephony/ims/ImsResolver;->-$$Nest$fgetmNumSlots(Lcom/android/internal/telephony/ims/ImsResolver;)I

    move-result v1

    if-ge v0, v1, :cond_47

    .line 1887
    iget-object v1, p0, Lcom/android/internal/telephony/ims/ImsResolver$9;->this$0:Lcom/android/internal/telephony/ims/ImsResolver;

    invoke-static {v1, v0}, Lcom/android/internal/telephony/ims/ImsResolver;->-$$Nest$mgetSubIdUsingPhoneId(Lcom/android/internal/telephony/ims/ImsResolver;I)I

    move-result v1

    .line 1888
    iget-object v2, p0, Lcom/android/internal/telephony/ims/ImsResolver$9;->this$0:Lcom/android/internal/telephony/ims/ImsResolver;

    invoke-static {v2, v0}, Lcom/android/internal/telephony/ims/ImsResolver;->-$$Nest$mgetSubId(Lcom/android/internal/telephony/ims/ImsResolver;I)I

    move-result v2

    if-ne v2, v1, :cond_18

    goto :goto_44

    .line 1896
    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSubscriptionsChangedListener slotId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", SubId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsResolver"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1897
    iget-object v2, p0, Lcom/android/internal/telephony/ims/ImsResolver$9;->this$0:Lcom/android/internal/telephony/ims/ImsResolver;

    invoke-static {v2}, Lcom/android/internal/telephony/ims/ImsResolver;->-$$Nest$fgetmHandler(Lcom/android/internal/telephony/ims/ImsResolver;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    :goto_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_47
    return-void
.end method
