.class Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;
.super Landroid/os/Handler;
.source "MtkLocationExt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;Landroid/os/Looper;)V
    .registers 3
    .param p2, "l"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    .line 113
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 114
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 118
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_36

    goto :goto_34

    .line 125
    :pswitch_6
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    invoke-static {v0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->-$$Nest$fgetmContext(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/location/BlueskyUtility;->sendBlueskyBroadcast(Landroid/content/Context;)V

    goto :goto_34

    .line 120
    :pswitch_10
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    invoke-static {v0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->-$$Nest$mgetGpsTimeSyncState(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Z

    move-result v0

    .line 121
    .local v0, "gpsTimeSyncStatus":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GPS Time sync is changed to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkLocationExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;->this$0:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;

    invoke-virtual {v1, v0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->onGpsTimeChanged(Z)V

    .line 123
    nop

    .line 129
    .end local v0    # "gpsTimeSyncStatus":Z
    :goto_34
    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x4
        :pswitch_10
        :pswitch_6
    .end packed-switch
.end method
