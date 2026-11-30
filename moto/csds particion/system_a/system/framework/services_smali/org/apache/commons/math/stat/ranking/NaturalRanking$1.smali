.class synthetic Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;
.super Ljava/lang/Object;
.source "NaturalRanking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/math/stat/ranking/NaturalRanking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

.field static final synthetic $SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 334
    invoke-static {}, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->values()[Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    const/4 v0, 0x1

    :try_start_a
    sget-object v1, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    sget-object v2, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->AVERAGE:Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v1

    :goto_16
    const/4 v1, 0x2

    :try_start_17
    sget-object v2, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    sget-object v3, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->MAXIMUM:Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v2

    :goto_23
    const/4 v2, 0x3

    :try_start_24
    sget-object v3, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    sget-object v4, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->MINIMUM:Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v3

    :goto_30
    const/4 v3, 0x4

    :try_start_31
    sget-object v4, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    sget-object v5, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->RANDOM:Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v4

    :goto_3d
    :try_start_3d
    sget-object v4, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$TiesStrategy:[I

    sget-object v5, Lorg/apache/commons/math/stat/ranking/TiesStrategy;->SEQUENTIAL:Lorg/apache/commons/math/stat/ranking/TiesStrategy;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    const/4 v6, 0x5

    aput v6, v4, v5
    :try_end_48
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3d .. :try_end_48} :catch_49

    goto :goto_4a

    :catch_49
    move-exception v4

    .line 200
    :goto_4a
    invoke-static {}, Lorg/apache/commons/math/stat/ranking/NaNStrategy;->values()[Lorg/apache/commons/math/stat/ranking/NaNStrategy;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

    :try_start_53
    sget-object v4, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

    sget-object v5, Lorg/apache/commons/math/stat/ranking/NaNStrategy;->MAXIMAL:Lorg/apache/commons/math/stat/ranking/NaNStrategy;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_5d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_53 .. :try_end_5d} :catch_5e

    goto :goto_5f

    :catch_5e
    move-exception v0

    :goto_5f
    :try_start_5f
    sget-object v0, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

    sget-object v4, Lorg/apache/commons/math/stat/ranking/NaNStrategy;->MINIMAL:Lorg/apache/commons/math/stat/ranking/NaNStrategy;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_6a

    goto :goto_6b

    :catch_6a
    move-exception v0

    :goto_6b
    :try_start_6b
    sget-object v0, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

    sget-object v1, Lorg/apache/commons/math/stat/ranking/NaNStrategy;->REMOVED:Lorg/apache/commons/math/stat/ranking/NaNStrategy;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_75
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6b .. :try_end_75} :catch_76

    goto :goto_77

    :catch_76
    move-exception v0

    :goto_77
    :try_start_77
    sget-object v0, Lorg/apache/commons/math/stat/ranking/NaturalRanking$1;->$SwitchMap$org$apache$commons$math$stat$ranking$NaNStrategy:[I

    sget-object v1, Lorg/apache/commons/math/stat/ranking/NaNStrategy;->FIXED:Lorg/apache/commons/math/stat/ranking/NaNStrategy;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_81
    .catch Ljava/lang/NoSuchFieldError; {:try_start_77 .. :try_end_81} :catch_82

    goto :goto_83

    :catch_82
    move-exception v0

    :goto_83
    return-void
.end method
