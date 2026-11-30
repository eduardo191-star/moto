.class public Lcom/mediatek/duraspeed/manager/d;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/manager/d$b;,
        Lcom/mediatek/duraspeed/manager/d$a;
    }
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "d"

.field private static final c:Ljava/lang/String; = "/sys/module/lowmemorykiller/parameters/minfree"

.field private static d:Lcom/mediatek/duraspeed/manager/d;


# instance fields
.field private a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 1
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic a(Lcom/mediatek/duraspeed/manager/d;)Lcom/mediatek/duraspeed/manager/DuraSpeedService;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/d;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic b()Ljava/lang/String;
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/manager/d;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public static declared-synchronized c()Lcom/mediatek/duraspeed/manager/d;
    .registers 2

    .line 1
    const-class v0, Lcom/mediatek/duraspeed/manager/d;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-object v1, Lcom/mediatek/duraspeed/manager/d;->d:Lcom/mediatek/duraspeed/manager/d;

    .line 5
    .line 6
    if-nez v1, :cond_11

    .line 7
    .line 8
    new-instance v1, Lcom/mediatek/duraspeed/manager/d;

    .line 9
    .line 10
    invoke-direct {v1}, Lcom/mediatek/duraspeed/manager/d;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lcom/mediatek/duraspeed/manager/d;->d:Lcom/mediatek/duraspeed/manager/d;

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :catchall_f
    move-exception v1

    .line 17
    goto :goto_15

    .line 18
    :cond_11
    :goto_11
    sget-object v1, Lcom/mediatek/duraspeed/manager/d;->d:Lcom/mediatek/duraspeed/manager/d;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :goto_15
    monitor-exit v0

    .line 23
    throw v1
.end method


# virtual methods
.method public d(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/d;->a:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    new-instance p1, Ljava/io/File;

    .line 4
    .line 5
    const-string v0, "/sys/module/lowmemorykiller/parameters/minfree"

    .line 6
    .line 7
    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_18

    .line 15
    .line 16
    new-instance p1, Lcom/mediatek/duraspeed/manager/d$b;

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-direct {p1, p0, v0}, Lcom/mediatek/duraspeed/manager/d$b;-><init>(Lcom/mediatek/duraspeed/manager/d;Lcom/mediatek/duraspeed/manager/e;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 23
    .line 24
    .line 25
    :cond_18
    return-void
.end method
