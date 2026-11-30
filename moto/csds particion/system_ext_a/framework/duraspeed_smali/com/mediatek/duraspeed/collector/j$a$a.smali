.class Lcom/mediatek/duraspeed/collector/j$a$a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/collector/j$a;->dispatchRecordingConfigChange(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/mediatek/duraspeed/collector/j$a;


# direct methods
.method constructor <init>(Lcom/mediatek/duraspeed/collector/j$a;Ljava/util/List;)V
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
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j$a$a;->b:Lcom/mediatek/duraspeed/collector/j$a;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/j$a$a;->a:Ljava/util/List;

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
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/j$a$a;->b:Lcom/mediatek/duraspeed/collector/j$a;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/mediatek/duraspeed/collector/j$a;->a:Lcom/mediatek/duraspeed/collector/j;

    .line 4
    .line 5
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/j;->j(Lcom/mediatek/duraspeed/collector/j;)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/j$a$a;->a:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_2d

    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Landroid/media/AudioRecordingConfiguration;

    .line 29
    .line 30
    invoke-virtual {v1}, Landroid/media/AudioRecordingConfiguration;->getClientPackageName()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/j$a$a;->b:Lcom/mediatek/duraspeed/collector/j$a;

    .line 35
    .line 36
    iget-object v2, v2, Lcom/mediatek/duraspeed/collector/j$a;->a:Lcom/mediatek/duraspeed/collector/j;

    .line 37
    .line 38
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/j;->j(Lcom/mediatek/duraspeed/collector/j;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    goto :goto_11

    .line 46
    :cond_2d
    return-void
.end method
