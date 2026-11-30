.class public Lcom/mediatek/duraspeed/utils/b;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final a:Ljava/lang/String; = "DuraSpeed"

.field private static final b:Z

.field private static final c:Z

.field public static final d:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const-string v0, "release-keys"

    .line 2
    .line 3
    sget-object v1, Landroid/os/Build;->TAGS:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    sput-boolean v0, Lcom/mediatek/duraspeed/utils/b;->b:Z

    .line 10
    .line 11
    const-string v0, "user"

    .line 12
    .line 13
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    sput-boolean v0, Lcom/mediatek/duraspeed/utils/b;->c:Z

    .line 20
    .line 21
    const-string v0, "persist.vendor.duraspeed.debug"

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const/4 v2, 0x1

    .line 29
    if-ne v2, v0, :cond_1f

    .line 30
    .line 31
    move v1, v2

    .line 32
    :cond_1f
    sput-boolean v1, Lcom/mediatek/duraspeed/utils/b;->d:Z

    .line 33
    .line 34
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

.method public static a(Ljava/lang/Object;ZLjava/lang/String;)V
    .registers 3

    .line 1
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/b;->d:Z

    .line 2
    .line 3
    if-nez p0, :cond_6

    .line 4
    .line 5
    if-eqz p1, :cond_13

    .line 6
    .line 7
    :cond_6
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/b;->b:Z

    .line 8
    .line 9
    if-eqz p0, :cond_e

    .line 10
    .line 11
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/b;->c:Z

    .line 12
    .line 13
    if-nez p0, :cond_13

    .line 14
    .line 15
    :cond_e
    const-string p0, "DuraSpeed"

    .line 16
    .line 17
    invoke-static {p0, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    :cond_13
    return-void
.end method

.method public static b(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    .line 1
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/b;->b:Z

    .line 2
    .line 3
    if-eqz p0, :cond_8

    .line 4
    .line 5
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/b;->c:Z

    .line 6
    .line 7
    if-nez p0, :cond_d

    .line 8
    .line 9
    :cond_8
    const-string p0, "DuraSpeed"

    .line 10
    .line 11
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method
