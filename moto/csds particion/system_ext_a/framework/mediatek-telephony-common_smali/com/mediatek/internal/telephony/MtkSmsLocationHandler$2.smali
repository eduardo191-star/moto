.class Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;
.super Ljava/lang/Object;
.source "MtkSmsLocationHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->pollLocationInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

.field final synthetic blacklist val$LocationInfoQueueCopy:Ljava/util/List;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Ljava/util/List;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 402
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 7

    .line 404
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    if-eqz v0, :cond_49

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pollLocationInfo: queue size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->val$LocationInfoQueueCopy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 407
    .local v1, "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->-$$Nest$mgetGeoLocationFromLatLong(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    move-result-object v2

    .line 408
    .local v2, "res":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    if-eqz v2, :cond_48

    .line 409
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    const/16 v4, 0xbbc

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v5, v2}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 411
    .end local v1    # "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    .end local v2    # "res":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    :cond_48
    goto :goto_28

    .line 413
    :cond_49
    return-void
.end method
