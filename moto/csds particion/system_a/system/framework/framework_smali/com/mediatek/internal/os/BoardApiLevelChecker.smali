.class public Lcom/mediatek/internal/os/BoardApiLevelChecker;
.super Ljava/lang/Object;
.source "BoardApiLevelChecker.java"


# static fields
.field private static final blacklist BOARD_API_LEVEL:I

.field private static final blacklist PROP_API_LEVEL:Ljava/lang/String; = "ro.board.api_level"

.field private static final blacklist PROP_FIRST_API_LEVEL:Ljava/lang/String; = "ro.board.first_api_level"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 14
    invoke-static {}, Lcom/mediatek/internal/os/BoardApiLevelChecker;->getBoardApiLevel()I

    move-result v0

    sput v0, Lcom/mediatek/internal/os/BoardApiLevelChecker;->BOARD_API_LEVEL:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist check(I)Z
    .registers 2
    .param p0, "requiredBoardApiLevel"    # I

    .line 29
    sget v0, Lcom/mediatek/internal/os/BoardApiLevelChecker;->BOARD_API_LEVEL:I

    if-eqz v0, :cond_b

    sget v0, Lcom/mediatek/internal/os/BoardApiLevelChecker;->BOARD_API_LEVEL:I

    if-lt v0, p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private static blacklist getBoardApiLevel()I
    .registers 2

    .line 17
    const-string v0, "ro.board.first_api_level"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 18
    .local v0, "firstApiLevel":I
    const-string v1, "ro.board.api_level"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 19
    .local v1, "apiLevel":I
    return v1
.end method
