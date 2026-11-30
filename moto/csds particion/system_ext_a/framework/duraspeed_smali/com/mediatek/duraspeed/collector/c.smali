.class public Lcom/mediatek/duraspeed/collector/c;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/os/Looper;

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/duraspeed/collector/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/c;->a:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/c;->b:Landroid/os/Looper;

    .line 7
    .line 8
    new-instance v0, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 14
    .line 15
    new-instance v1, Lcom/mediatek/duraspeed/collector/o;

    .line 16
    .line 17
    invoke-direct {v1, p1}, Lcom/mediatek/duraspeed/collector/o;-><init>(Landroid/content/Context;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 24
    .line 25
    new-instance v1, Lcom/mediatek/duraspeed/collector/a;

    .line 26
    .line 27
    invoke-direct {v1, p1}, Lcom/mediatek/duraspeed/collector/a;-><init>(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 34
    .line 35
    new-instance v1, Lcom/mediatek/duraspeed/collector/d;

    .line 36
    .line 37
    invoke-direct {v1, p1}, Lcom/mediatek/duraspeed/collector/d;-><init>(Landroid/content/Context;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 44
    .line 45
    new-instance v1, Lcom/mediatek/duraspeed/collector/e;

    .line 46
    .line 47
    invoke-direct {v1, p1}, Lcom/mediatek/duraspeed/collector/e;-><init>(Landroid/content/Context;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 54
    .line 55
    new-instance v1, Lcom/mediatek/duraspeed/collector/f;

    .line 56
    .line 57
    invoke-direct {v1, p1, p2}, Lcom/mediatek/duraspeed/collector/f;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 64
    .line 65
    new-instance v1, Lcom/mediatek/duraspeed/collector/i;

    .line 66
    .line 67
    invoke-direct {v1, p1}, Lcom/mediatek/duraspeed/collector/i;-><init>(Landroid/content/Context;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 74
    .line 75
    new-instance v1, Lcom/mediatek/duraspeed/collector/j;

    .line 76
    .line 77
    invoke-direct {v1, p1, p2}, Lcom/mediatek/duraspeed/collector/j;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 84
    .line 85
    new-instance v1, Lcom/mediatek/duraspeed/collector/m;

    .line 86
    .line 87
    invoke-direct {v1, p1, p2}, Lcom/mediatek/duraspeed/collector/m;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    iget-object p2, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 94
    .line 95
    new-instance v0, Lcom/mediatek/duraspeed/collector/r;

    .line 96
    .line 97
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/collector/r;-><init>(Landroid/content/Context;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    iget-object p2, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 104
    .line 105
    new-instance v0, Lcom/mediatek/duraspeed/collector/q;

    .line 106
    .line 107
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/collector/q;-><init>(Landroid/content/Context;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    iget-object p2, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 114
    .line 115
    new-instance v0, Lcom/mediatek/duraspeed/collector/h;

    .line 116
    .line 117
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/collector/h;-><init>(Landroid/content/Context;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    .line 122
    .line 123
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 124
    .line 125
    new-instance p2, Lcom/mediatek/duraspeed/collector/p;

    .line 126
    .line 127
    invoke-direct {p2, p1}, Lcom/mediatek/duraspeed/collector/p;-><init>(Landroid/content/Context;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lcom/mediatek/duraspeed/collector/b;->b(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public b()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/b;->c()V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public c(Z)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lcom/mediatek/duraspeed/collector/b;->d(Z)V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public d()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/b;->e()V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public e()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/b;->f()V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public f()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/b;->g()V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method

.method public g()V
    .registers 5

    .line 1
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->s:Z

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 6
    .line 7
    new-instance v1, La/b;

    .line 8
    .line 9
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/c;->a:Landroid/content/Context;

    .line 10
    .line 11
    invoke-direct {v1, v2}, La/b;-><init>(Landroid/content/Context;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_10
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->r:Z

    .line 18
    .line 19
    if-eqz v0, :cond_22

    .line 20
    .line 21
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 22
    .line 23
    new-instance v1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;

    .line 24
    .line 25
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/c;->a:Landroid/content/Context;

    .line 26
    .line 27
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/c;->b:Landroid/os/Looper;

    .line 28
    .line 29
    invoke-direct {v1, v2, v3}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    :cond_22
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    :goto_28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_38

    .line 46
    .line 47
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 52
    .line 53
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/b;->h()V

    .line 54
    .line 55
    .line 56
    goto :goto_28

    .line 57
    :cond_38
    return-void
.end method

.method public h(Landroid/util/ArrayMap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/c;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/mediatek/duraspeed/collector/b;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lcom/mediatek/duraspeed/collector/b;->i(Landroid/util/ArrayMap;)V

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :cond_16
    return-void
.end method
