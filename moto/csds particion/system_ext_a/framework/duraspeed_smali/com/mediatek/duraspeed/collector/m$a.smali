.class Lcom/mediatek/duraspeed/collector/m$a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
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
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/l;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/collector/m$a;-><init>(Lcom/mediatek/duraspeed/collector/m;)V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lcom/mediatek/duraspeed/collector/m;->o(Lcom/mediatek/duraspeed/collector/m;I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 8
    .line 9
    invoke-static {v1}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 21
    .line 22
    invoke-static {p1}, Lcom/mediatek/duraspeed/collector/m;->k(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-eqz p1, :cond_24

    .line 31
    .line 32
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 33
    .line 34
    invoke-static {p0, v0}, Lcom/mediatek/duraspeed/collector/m;->n(Lcom/mediatek/duraspeed/collector/m;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :cond_24
    return-void
.end method

.method public onDisplayChanged(I)V
    .registers 2

    .line 1
    return-void
.end method

.method public onDisplayRemoved(I)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Ljava/lang/String;

    .line 16
    .line 17
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 18
    .line 19
    invoke-static {v1}, Lcom/mediatek/duraspeed/collector/m;->l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 31
    .line 32
    invoke-static {p1}, Lcom/mediatek/duraspeed/collector/m;->j(Lcom/mediatek/duraspeed/collector/m;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    if-eqz p1, :cond_37

    .line 37
    .line 38
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 39
    .line 40
    invoke-static {p1}, Lcom/mediatek/duraspeed/collector/m;->j(Lcom/mediatek/duraspeed/collector/m;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_37

    .line 49
    .line 50
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m$a;->a:Lcom/mediatek/duraspeed/collector/m;

    .line 51
    .line 52
    const/4 p1, 0x0

    .line 53
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/collector/m;->n(Lcom/mediatek/duraspeed/collector/m;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    :cond_37
    return-void
.end method
