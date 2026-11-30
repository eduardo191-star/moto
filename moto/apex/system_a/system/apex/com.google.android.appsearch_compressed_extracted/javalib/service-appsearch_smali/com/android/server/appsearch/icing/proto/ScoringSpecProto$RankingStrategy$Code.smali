.class public final enum Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
.super Ljava/lang/Enum;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;",
        ">;",
        "Lcom/android/server/appsearch/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum ADVANCED_SCORING_EXPRESSION:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum CREATION_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum DOCUMENT_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum JOIN_AGGREGATE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum RELEVANCE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE1_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE1_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE2_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE2_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE3_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

.field public static final enum USAGE_TYPE3_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 12
    .line 13
    const-string v2, "DOCUMENT_SCORE"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->DOCUMENT_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 20
    .line 21
    new-instance v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 22
    .line 23
    const-string v3, "CREATION_TIMESTAMP"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->CREATION_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 30
    .line 31
    new-instance v3, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 32
    .line 33
    const-string v4, "USAGE_TYPE1_COUNT"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5, v5}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 40
    .line 41
    new-instance v4, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 42
    .line 43
    const-string v5, "USAGE_TYPE2_COUNT"

    .line 44
    .line 45
    const/4 v6, 0x4

    .line 46
    invoke-direct {v4, v5, v6, v6}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 47
    .line 48
    .line 49
    sput-object v4, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 50
    .line 51
    new-instance v5, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 52
    .line 53
    const-string v6, "USAGE_TYPE3_COUNT"

    .line 54
    .line 55
    const/4 v7, 0x5

    .line 56
    invoke-direct {v5, v6, v7, v7}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 57
    .line 58
    .line 59
    sput-object v5, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE3_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 60
    .line 61
    new-instance v6, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 62
    .line 63
    const-string v7, "USAGE_TYPE1_LAST_USED_TIMESTAMP"

    .line 64
    .line 65
    const/4 v8, 0x6

    .line 66
    invoke-direct {v6, v7, v8, v8}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 67
    .line 68
    .line 69
    sput-object v6, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 70
    .line 71
    new-instance v7, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 72
    .line 73
    const-string v8, "USAGE_TYPE2_LAST_USED_TIMESTAMP"

    .line 74
    .line 75
    const/4 v9, 0x7

    .line 76
    invoke-direct {v7, v8, v9, v9}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 77
    .line 78
    .line 79
    sput-object v7, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 80
    .line 81
    new-instance v8, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 82
    .line 83
    const-string v9, "USAGE_TYPE3_LAST_USED_TIMESTAMP"

    .line 84
    .line 85
    const/16 v10, 0x8

    .line 86
    .line 87
    invoke-direct {v8, v9, v10, v10}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 88
    .line 89
    .line 90
    sput-object v8, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE3_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 91
    .line 92
    new-instance v9, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 93
    .line 94
    const-string v10, "RELEVANCE_SCORE"

    .line 95
    .line 96
    const/16 v11, 0x9

    .line 97
    .line 98
    invoke-direct {v9, v10, v11, v11}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 99
    .line 100
    .line 101
    sput-object v9, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->RELEVANCE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 102
    .line 103
    new-instance v10, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 104
    .line 105
    const-string v11, "JOIN_AGGREGATE_SCORE"

    .line 106
    .line 107
    const/16 v12, 0xa

    .line 108
    .line 109
    invoke-direct {v10, v11, v12, v12}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 110
    .line 111
    .line 112
    sput-object v10, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->JOIN_AGGREGATE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 113
    .line 114
    new-instance v11, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 115
    .line 116
    const-string v12, "ADVANCED_SCORING_EXPRESSION"

    .line 117
    .line 118
    const/16 v13, 0xb

    .line 119
    .line 120
    invoke-direct {v11, v12, v13, v13}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;-><init>(Ljava/lang/String;II)V

    .line 121
    .line 122
    .line 123
    sput-object v11, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->ADVANCED_SCORING_EXPRESSION:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 124
    .line 125
    filled-new-array/range {v0 .. v11}, [Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 130
    .line 131
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 1

    .line 1
    packed-switch p0, :pswitch_data_2a

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0

    .line 6
    :pswitch_5
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->ADVANCED_SCORING_EXPRESSION:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_8
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->JOIN_AGGREGATE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_b
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->RELEVANCE_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_e
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE3_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_11
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_14
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_LAST_USED_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_17
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE3_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_1a
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE2_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_1d
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->USAGE_TYPE1_COUNT:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_20
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->CREATION_TIMESTAMP:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_23
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->DOCUMENT_SCORE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_26
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 40
    .line 41
    return-object p0

    .line 42
    nop

    .line 43
    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->value:I

    .line 2
    .line 3
    return p0
.end method
