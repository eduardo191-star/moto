.class public Lcom/mediatek/duraspeed/suppress/a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/mediatek/duraspeed/suppress/SuppressAction;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 5
    .line 6
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->getInstance()Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Lcom/mediatek/duraspeed/suppress/a;->b:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 4

    .line 1
    if-nez p1, :cond_3

    .line 2
    .line 3
    return-void

    .line 4
    :cond_3
    iget-object v0, p0, Lcom/mediatek/duraspeed/suppress/a;->b:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 7
    .line 8
    invoke-virtual {v0, v1, p1}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->addToSuppressRestartList(Landroid/content/Context;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 12
    .line 13
    invoke-static {v0}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0, p1}, Lb/b;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    if-nez v0, :cond_18

    .line 22
    .line 23
    const-string v0, "0"

    .line 24
    .line 25
    :cond_18
    iget-object v1, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 26
    .line 27
    invoke-static {v1}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {v1, p1}, Lb/c;->d(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-nez v1, :cond_30

    .line 36
    .line 37
    iget-object v0, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 38
    .line 39
    invoke-static {v0}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    const/4 v1, 0x1

    .line 44
    invoke-virtual {v0, p1, v1}, Lb/c;->g(Ljava/lang/String;I)V

    .line 45
    .line 46
    .line 47
    const-string v0, "1"

    .line 48
    .line 49
    :cond_30
    iget-object p0, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 50
    .line 51
    invoke-static {p0}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    const-string v1, "restricted"

    .line 56
    .line 57
    invoke-virtual {p0, p1, v1, v0}, Lb/b;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    if-nez p1, :cond_8

    .line 2
    .line 3
    const-string p1, "packageList = null, just return"

    .line 4
    .line 5
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    const/4 v0, 0x0

    .line 10
    :goto_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-ge v0, v1, :cond_21

    .line 15
    .line 16
    iget-object v1, p0, Lcom/mediatek/duraspeed/suppress/a;->a:Landroid/content/Context;

    .line 17
    .line 18
    invoke-static {v1}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    add-int/lit8 v0, v0, 0x1

    .line 32
    .line 33
    goto :goto_9

    .line 34
    :cond_21
    return-void
.end method

.method public c(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/suppress/a;->b:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->updateNotRemoveAlarmList(Ljava/util/List;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
