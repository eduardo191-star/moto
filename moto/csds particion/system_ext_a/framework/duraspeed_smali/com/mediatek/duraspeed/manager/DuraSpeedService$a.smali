.class Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;
.super Ljava/util/TimerTask;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;


# direct methods
.method constructor <init>(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->a(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Lb/b;->f()Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const/4 v1, 0x0

    .line 20
    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-eqz v2, :cond_49

    .line 25
    .line 26
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    check-cast v2, Lb/a;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 33
    .line 34
    .line 35
    move-result-wide v3

    .line 36
    invoke-virtual {v2}, Lb/a;->d()J

    .line 37
    .line 38
    .line 39
    move-result-wide v5

    .line 40
    sub-long/2addr v3, v5

    .line 41
    sget-wide v5, Lcom/mediatek/duraspeed/utils/c;->w:J

    .line 42
    .line 43
    const-wide/16 v7, 0x4

    .line 44
    .line 45
    mul-long/2addr v7, v5

    .line 46
    cmp-long v7, v3, v7

    .line 47
    .line 48
    if-lez v7, :cond_43

    .line 49
    .line 50
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 51
    .line 52
    invoke-static {v3}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->a(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Landroid/content/Context;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-static {v3}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-virtual {v2}, Lb/a;->b()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    invoke-virtual {v3, v2}, Lb/b;->a(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    goto :goto_13

    .line 68
    :cond_43
    cmp-long v2, v3, v5

    .line 69
    .line 70
    if-gez v2, :cond_13

    .line 71
    .line 72
    const/4 v1, 0x1

    .line 73
    goto :goto_13

    .line 74
    :cond_49
    if-eqz v1, :cond_50

    .line 75
    .line 76
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 77
    .line 78
    invoke-static {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V

    .line 79
    .line 80
    .line 81
    :cond_50
    return-void
.end method
