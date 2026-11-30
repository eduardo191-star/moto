.class Lcom/mediatek/duraspeed/monitor/c$a;
.super Landroid/os/UEventObserver;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/monitor/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/monitor/c;


# direct methods
.method private constructor <init>(Lcom/mediatek/duraspeed/monitor/c;)V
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
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/c$a;->a:Lcom/mediatek/duraspeed/monitor/c;

    invoke-direct {p0}, Landroid/os/UEventObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/monitor/c;Lcom/mediatek/duraspeed/monitor/b;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/monitor/c$a;-><init>(Lcom/mediatek/duraspeed/monitor/c;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    .line 1
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_1d

    .line 6
    .line 7
    const-string p0, "="

    .line 8
    .line 9
    invoke-virtual {p2, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    add-int/lit8 p0, p0, 0x1

    .line 14
    .line 15
    const-string p1, " "

    .line 16
    .line 17
    invoke-virtual {p2, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    invoke-virtual {p2, p0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    goto :goto_1e

    .line 30
    :cond_1d
    const/4 p0, 0x0

    .line 31
    :goto_1e
    return p0
.end method


# virtual methods
.method public onUEvent(Landroid/os/UEventObserver$UEvent;)V
    .registers 5

    .line 1
    const-string v0, "OOM_SCORE_ADJ"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/os/UEventObserver$UEvent;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    const-string v0, "MINFREE"

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/os/UEventObserver$UEvent;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    if-eqz p1, :cond_26

    .line 13
    .line 14
    :try_start_d
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c$a;->a:Lcom/mediatek/duraspeed/monitor/c;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    mul-int/lit16 p1, p1, 0x400

    .line 25
    .line 26
    div-int/lit16 p1, p1, 0x100

    .line 27
    .line 28
    const/4 v1, 0x1

    .line 29
    const/4 v2, -0x1

    .line 30
    invoke-virtual {v0, v1, v2, p1}, Lcom/mediatek/duraspeed/monitor/c;->h(ZII)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_20} :catch_21

    .line 31
    .line 32
    .line 33
    goto :goto_26

    .line 34
    :catch_21
    const-string p1, "need check minFree translate to int"

    .line 35
    .line 36
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    :cond_26
    :goto_26
    return-void
.end method
