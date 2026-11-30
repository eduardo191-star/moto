.class Lcom/android/internal/telephony/ServiceStateTracker$4;
.super Landroid/os/Handler;
.source "ServiceStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/ServiceStateTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/ServiceStateTracker;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/ServiceStateTracker;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2313
    iput-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 7

    .line 2316
    invoke-static {}, Lcom/android/internal/telephony/ServiceStateTracker;->-$$Nest$sfgetDBG_SIGNAL_SMOOTHING()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 2317
    iget-object v0, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mHandler_RegistrationState, mPhone.getServiceState().getVoiceRegState(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v2, v2, Lcom/android/internal/telephony/ServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 2318
    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2317
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/ServiceStateTracker;->log(Ljava/lang/String;)V

    .line 2319
    iget-object v0, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mHandler_RegistrationState, mPhone.getServiceState().getDataRegState(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v2, v2, Lcom/android/internal/telephony/ServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 2320
    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2319
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/ServiceStateTracker;->log(Ljava/lang/String;)V

    .line 2323
    :cond_4a
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_73

    const/4 v1, 0x5

    if-eq v0, v1, :cond_6b

    .line 2354
    iget-object p0, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "signalsmoth mHandler_RegistrationState default: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->loge(Ljava/lang/String;)V

    goto :goto_d4

    .line 2349
    :cond_6b
    iget-object p0, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    const-string p1, "signalsmoth handleMessage.EVENT_POLL_STATE_PS_CELLULAR_REGISTRATION"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_d4

    .line 2329
    :cond_73
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    const-string v0, "signalsmoth mHandler_RegistrationState go to pollStateDone"

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/ServiceStateTracker;->log(Ljava/lang/String;)V

    .line 2330
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/internal/telephony/ServiceStateTracker;->-$$Nest$fputoldVoiceRegState(Lcom/android/internal/telephony/ServiceStateTracker;I)V

    .line 2331
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/ServiceStateTracker;->-$$Nest$fputoldDataRegState(Lcom/android/internal/telephony/ServiceStateTracker;I)V

    .line 2332
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-virtual {p1}, Lcom/android/internal/telephony/ServiceStateTracker;->pollStateDone()V

    .line 2334
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object p1, p1, Lcom/android/internal/telephony/ServiceStateTracker;->mNetworkDetachedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 2335
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object p1, p1, Lcom/android/internal/telephony/ServiceStateTracker;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getAvailableTransports()[I

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_9c
    if-ge v2, v0, :cond_ba

    aget v3, p1, v2

    .line 2336
    iget-object v4, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v4, v4, Lcom/android/internal/telephony/ServiceStateTracker;->mDetachedRegistrants:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_b7

    .line 2337
    iget-object v4, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v4, v4, Lcom/android/internal/telephony/ServiceStateTracker;->mDetachedRegistrants:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    :cond_b7
    add-int/lit8 v2, v2, 0x1

    goto :goto_9c

    .line 2341
    :cond_ba
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-virtual {p1}, Lcom/android/internal/telephony/ServiceStateTracker;->notifyVoiceRegStateRilRadioTechnologyChanged()V

    .line 2342
    iget-object p1, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object p1, p1, Lcom/android/internal/telephony/ServiceStateTracker;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getAvailableTransports()[I

    move-result-object p1

    array-length v0, p1

    :goto_c8
    if-ge v1, v0, :cond_d4

    aget v2, p1, v1

    .line 2343
    iget-object v3, p0, Lcom/android/internal/telephony/ServiceStateTracker$4;->this$0:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/ServiceStateTracker;->notifyDataRegStateRilRadioTechnologyChanged(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c8

    :cond_d4
    :goto_d4
    return-void
.end method
