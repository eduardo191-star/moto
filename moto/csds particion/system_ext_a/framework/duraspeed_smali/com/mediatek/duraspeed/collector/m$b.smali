.class Lcom/mediatek/duraspeed/collector/m$b;
.super Landroid/media/projection/IMediaProjectionWatcherCallback$Stub;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/collector/m;


# direct methods
.method private constructor <init>(Lcom/mediatek/duraspeed/collector/m;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    invoke-direct {p0}, Landroid/media/projection/IMediaProjectionWatcherCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/n;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/collector/m$b;-><init>(Lcom/mediatek/duraspeed/collector/m;)V

    return-void
.end method


# virtual methods
.method public onRecordingSessionSet(Landroid/media/projection/MediaProjectionInfo;Landroid/view/ContentRecordingSession;)V
    .registers 3
    .param p1    # Landroid/media/projection/MediaProjectionInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ContentRecordingSession;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1
    return-void
.end method

.method public onStart(Landroid/media/projection/MediaProjectionInfo;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/m;->m(Lcom/mediatek/duraspeed/collector/m;)Landroid/os/Handler;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Lcom/mediatek/duraspeed/collector/m$b$a;

    .line 8
    .line 9
    invoke-direct {v1, p0, p1}, Lcom/mediatek/duraspeed/collector/m$b$a;-><init>(Lcom/mediatek/duraspeed/collector/m$b;Landroid/media/projection/MediaProjectionInfo;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public onStop(Landroid/media/projection/MediaProjectionInfo;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/m;->m(Lcom/mediatek/duraspeed/collector/m;)Landroid/os/Handler;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Lcom/mediatek/duraspeed/collector/m$b$b;

    .line 8
    .line 9
    invoke-direct {v1, p0, p1}, Lcom/mediatek/duraspeed/collector/m$b$b;-><init>(Lcom/mediatek/duraspeed/collector/m$b;Landroid/media/projection/MediaProjectionInfo;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method
