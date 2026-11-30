.class Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;
.super Landroid/os/Handler;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;


# direct methods
.method public constructor <init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;Landroid/os/Looper;)V
    .registers 3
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

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;->a:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    if-eqz p1, :cond_5

    .line 4
    .line 5
    goto :goto_18

    .line 6
    :cond_5
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;->a:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;

    .line 7
    .line 8
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->statsTraffic()V

    .line 9
    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;->a:Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;

    .line 17
    .line 18
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->j(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)J

    .line 19
    .line 20
    .line 21
    move-result-wide v0

    .line 22
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 23
    .line 24
    .line 25
    :goto_18
    return-void
.end method
