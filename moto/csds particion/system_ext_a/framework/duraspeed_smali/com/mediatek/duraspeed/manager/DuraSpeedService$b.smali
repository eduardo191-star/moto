.class Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;
.super Landroid/database/ContentObserver;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/manager/DuraSpeedService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;


# direct methods
.method public constructor <init>(Lcom/mediatek/duraspeed/manager/DuraSpeedService;Landroid/os/Handler;)V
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
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6

    .line 1
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->a(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    const-string p2, "setting.duraspeed.enabled"

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-static {p1, p2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    const/4 p2, 0x1

    .line 19
    if-ne p1, p2, :cond_15

    .line 20
    .line 21
    move v0, p2

    .line 22
    :cond_15
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 23
    .line 24
    invoke-static {p1, v0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e(Lcom/mediatek/duraspeed/manager/DuraSpeedService;Z)V

    .line 25
    .line 26
    .line 27
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 28
    .line 29
    new-instance v1, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 32
    .line 33
    .line 34
    const-string v2, "onChange, checked: "

    .line 35
    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-static {p1, p2, v1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 47
    .line 48
    .line 49
    if-eqz v0, :cond_45

    .line 50
    .line 51
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 52
    .line 53
    invoke-static {p1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->b(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/a;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/monitor/a;->e()V

    .line 58
    .line 59
    .line 60
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 61
    .line 62
    invoke-static {p1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->d(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/c;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/monitor/c;->f()V

    .line 67
    .line 68
    .line 69
    goto :goto_57

    .line 70
    :cond_45
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 71
    .line 72
    invoke-static {p1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->b(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/a;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/monitor/a;->f()V

    .line 77
    .line 78
    .line 79
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 80
    .line 81
    invoke-static {p1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->d(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/c;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/monitor/c;->g()V

    .line 86
    .line 87
    .line 88
    :goto_57
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 89
    .line 90
    invoke-static {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->c(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/manager/c;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-virtual {p0, v0}, Lcom/mediatek/duraspeed/manager/c;->v(Z)V

    .line 95
    .line 96
    .line 97
    return-void
.end method
