.class Lcom/mediatek/duraspeed/collector/f$a$a;
.super Landroid/os/CountDownTimer;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/collector/f$a;->onPlaybackConfigChanged(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/mediatek/duraspeed/collector/f$a;


# direct methods
.method constructor <init>(Lcom/mediatek/duraspeed/collector/f$a;JJLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->b:Lcom/mediatek/duraspeed/collector/f$a;

    .line 2
    .line 3
    iput-object p6, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->a:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->b:Lcom/mediatek/duraspeed/collector/f$a;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->a:Ljava/lang/String;

    .line 14
    .line 15
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_21

    .line 20
    .line 21
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->b:Lcom/mediatek/duraspeed/collector/f$a;

    .line 22
    .line 23
    iget-object v0, v0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 24
    .line 25
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/f$a$a;->a:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    :cond_21
    return-void
.end method

.method public onTick(J)V
    .registers 3

    .line 1
    return-void
.end method
