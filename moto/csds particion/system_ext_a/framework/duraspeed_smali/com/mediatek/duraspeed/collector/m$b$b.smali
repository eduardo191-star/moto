.class Lcom/mediatek/duraspeed/collector/m$b$b;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/collector/m$b;->onStop(Landroid/media/projection/MediaProjectionInfo;)V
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
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->a:Landroid/media/projection/MediaProjectionInfo;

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
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->a:Landroid/media/projection/MediaProjectionInfo;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_a

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionInfo;->getPackageName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    goto :goto_b

    .line 11
    :cond_a
    move-object v0, v1

    .line 12
    :goto_b
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 13
    .line 14
    iget-object v2, v2, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 15
    .line 16
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    :cond_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-eqz v3, :cond_4b

    .line 33
    .line 34
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Integer;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 41
    .line 42
    .line 43
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 44
    .line 45
    iget-object v4, v4, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 46
    .line 47
    invoke-static {v4}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    check-cast v4, Ljava/lang/String;

    .line 56
    .line 57
    if-eqz v4, :cond_1b

    .line 58
    .line 59
    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    if-eqz v4, :cond_1b

    .line 64
    .line 65
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 66
    .line 67
    iget-object v2, v2, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 68
    .line 69
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    :cond_4b
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 77
    .line 78
    iget-object v2, v2, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 79
    .line 80
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/m;->j(Lcom/mediatek/duraspeed/collector/m;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    if-eqz v2, :cond_6a

    .line 85
    .line 86
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 87
    .line 88
    iget-object v2, v2, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 89
    .line 90
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/m;->j(Lcom/mediatek/duraspeed/collector/m;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v0

    .line 98
    if-eqz v0, :cond_6a

    .line 99
    .line 100
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$b$b;->b:Lcom/mediatek/duraspeed/collector/m$b;

    .line 101
    .line 102
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$b;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 103
    .line 104
    invoke-static {p0, v1}, Lcom/mediatek/duraspeed/collector/m;->n(Lcom/mediatek/duraspeed/collector/m;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    :cond_6a
    return-void
.end method
