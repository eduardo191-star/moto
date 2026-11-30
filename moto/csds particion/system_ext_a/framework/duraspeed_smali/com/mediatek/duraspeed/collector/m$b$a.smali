.class Lcom/mediatek/duraspeed/collector/m$b$a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/collector/m$b;->onStart(Landroid/media/projection/MediaProjectionInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/media/projection/MediaProjectionInfo;

.field final synthetic b:Lcom/mediatek/duraspeed/collector/m$b;


# direct methods
.method constructor <init>(Lcom/mediatek/duraspeed/collector/m$b;Landroid/media/projection/MediaProjectionInfo;)V
    .registers 3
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

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m$b$a;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/m$b$a;->a:Landroid/media/projection/MediaProjectionInfo;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$b$a;->a:Landroid/media/projection/MediaProjectionInfo;

    .line 2
    .line 3
    if-eqz v0, :cond_9

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionInfo;->getPackageName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    goto :goto_a

    .line 10
    :cond_9
    const/4 v0, 0x0

    .line 11
    :goto_a
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$b$a;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 14
    .line 15
    invoke-static {p0}, Lcom/mediatek/duraspeed/collector/m;->k(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    return-void
.end method
