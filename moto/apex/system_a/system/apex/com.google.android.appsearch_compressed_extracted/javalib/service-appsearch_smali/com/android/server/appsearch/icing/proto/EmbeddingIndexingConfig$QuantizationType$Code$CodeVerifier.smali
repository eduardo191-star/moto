.class public final Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;

.field public static final INSTANCE$1:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;

    .line 8
    .line 9
    new-instance v0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;

    .line 16
    .line 17
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final isInRange(I)Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code$CodeVerifier;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_28

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    if-eqz p1, :cond_f

    .line 8
    .line 9
    if-eq p1, p0, :cond_c

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    goto :goto_11

    .line 13
    :cond_c
    sget-object p1, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->LINEAR_SEARCH:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :cond_f
    sget-object p1, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 17
    .line 18
    :goto_11
    if-eqz p1, :cond_14

    .line 19
    .line 20
    goto :goto_15

    .line 21
    :cond_14
    const/4 p0, 0x0

    .line 22
    :goto_15
    return p0

    .line 23
    :pswitch_16
    const/4 p0, 0x1

    .line 24
    if-eqz p1, :cond_20

    .line 25
    .line 26
    if-eq p1, p0, :cond_1d

    .line 27
    .line 28
    const/4 p1, 0x0

    .line 29
    goto :goto_22

    .line 30
    :cond_1d
    sget-object p1, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;->QUANTIZE_8_BIT:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;

    .line 31
    .line 32
    goto :goto_22

    .line 33
    :cond_20
    sget-object p1, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;

    .line 34
    .line 35
    :goto_22
    if-eqz p1, :cond_25

    .line 36
    .line 37
    goto :goto_26

    .line 38
    :cond_25
    const/4 p0, 0x0

    .line 39
    :goto_26
    return p0

    .line 40
    nop

    .line 41
    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_16
    .end packed-switch
.end method
