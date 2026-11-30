.class Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;
.super Ljava/lang/Object;
.source "MtkSmsLocationHandler.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocationListenerImp"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V

    return-void
.end method


# virtual methods
.method public whitelist onLocationChanged(Landroid/location/Location;)V
    .registers 11
    .param p1, "location"    # Landroid/location/Location;

    .line 201
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLocationChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 203
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v0

    .line 204
    .local v0, "newFlpTime":J
    const-string v2, "MtkSmsLocationHandler"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onLocationChanged newFlpTime: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v2, 0x0

    .line 206
    .local v2, "isCache":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->-$$Nest$fgetmLocationInfoQueue(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_85

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 207
    .local v4, "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onLocationChanged locationInfo time: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v4, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mTime:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 208
    iget-wide v5, v4, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mTime:J

    cmp-long v5, v5, v0

    if-nez v5, :cond_84

    .line 209
    const/4 v2, 0x1

    .line 210
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onLocationChanged isCache: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 212
    .end local v4    # "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    :cond_84
    goto :goto_3f

    .line 214
    :cond_85
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->-$$Nest$mcancelLocationRequest(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V

    .line 215
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->-$$Nest$fgetmLocationTimeoutLock(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 216
    :try_start_91
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->-$$Nest$fputmLocationTimeout(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Z)V

    .line 217
    monitor-exit v3
    :try_end_98
    .catchall {:try_start_91 .. :try_end_98} :catchall_ab

    .line 219
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    const/16 v4, 0xbb9

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->removeMessages(I)V

    .line 221
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    const/16 v4, 0xbba

    invoke-virtual {v3, v4, v5, v5, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 222
    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 223
    return-void

    .line 217
    :catchall_ab
    move-exception v4

    :try_start_ac
    monitor-exit v3
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ab

    throw v4
.end method

.method public whitelist onProviderDisabled(Ljava/lang/String;)V
    .registers 5
    .param p1, "provider"    # Ljava/lang/String;

    .line 227
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProviderDisabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 228
    return-void
.end method

.method public whitelist onProviderEnabled(Ljava/lang/String;)V
    .registers 5
    .param p1, "provider"    # Ljava/lang/String;

    .line 232
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProviderEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 233
    return-void
.end method

.method public whitelist onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 7
    .param p1, "provider"    # Ljava/lang/String;
    .param p2, "status"    # I
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 237
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;->this$0:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStatusChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 238
    return-void
.end method
