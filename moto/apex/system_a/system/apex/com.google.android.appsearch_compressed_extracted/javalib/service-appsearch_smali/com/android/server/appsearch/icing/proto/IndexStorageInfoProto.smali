.class public final Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

.field public static final INDEX_SIZE_FIELD_NUMBER:I = 0x1

.field public static final LITE_INDEX_HIT_BUFFER_SIZE_FIELD_NUMBER:I = 0x3

.field public static final LITE_INDEX_LEXICON_SIZE_FIELD_NUMBER:I = 0x2

.field public static final MAIN_INDEX_BLOCK_SIZE_FIELD_NUMBER:I = 0x6

.field public static final MAIN_INDEX_LEXICON_SIZE_FIELD_NUMBER:I = 0x4

.field public static final MAIN_INDEX_STORAGE_SIZE_FIELD_NUMBER:I = 0x5

.field public static final MIN_FREE_FRACTION_FIELD_NUMBER:I = 0x8

.field public static final NUM_BLOCKS_FIELD_NUMBER:I = 0x7

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private indexSize_:J

.field private liteIndexHitBufferSize_:J

.field private liteIndexLexiconSize_:J

.field private mainIndexBlockSize_:J

.field private mainIndexLexiconSize_:J

.field private mainIndexStorageSize_:J

.field private minFreeFraction_:F

.field private numBlocks_:I


# direct methods
.method public static bridge synthetic -$$Nest$msetIndexSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setIndexSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLiteIndexHitBufferSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setLiteIndexHitBufferSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLiteIndexLexiconSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setLiteIndexLexiconSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMainIndexBlockSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setMainIndexBlockSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMainIndexLexiconSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setMainIndexLexiconSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMainIndexStorageSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setMainIndexStorageSize(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMinFreeFraction(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;F)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setMinFreeFraction(F)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumBlocks(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->setNumBlocks(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setIndexSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->indexSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexHitBufferSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->liteIndexHitBufferSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexLexiconSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->liteIndexLexiconSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setMainIndexBlockSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexBlockSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setMainIndexLexiconSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexLexiconSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setMainIndexStorageSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexStorageSize_:J

    .line 8
    .line 9
    return-void
.end method

.method private setMinFreeFraction(F)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->minFreeFraction_:F

    .line 8
    .line 9
    return-void
.end method

.method private setNumBlocks(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->numBlocks_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 11

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_64

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "indexSize_"

    .line 73
    .line 74
    const-string v2, "liteIndexLexiconSize_"

    .line 75
    .line 76
    const-string v3, "liteIndexHitBufferSize_"

    .line 77
    .line 78
    const-string v4, "mainIndexLexiconSize_"

    .line 79
    .line 80
    const-string v5, "mainIndexStorageSize_"

    .line 81
    .line 82
    const-string v6, "mainIndexBlockSize_"

    .line 83
    .line 84
    const-string v7, "numBlocks_"

    .line 85
    .line 86
    const-string v8, "minFreeFraction_"

    .line 87
    .line 88
    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0000\u0000\u0001\u1002\u0000\u0002\u1002\u0001\u0003\u1002\u0002\u0004\u1002\u0003\u0005\u1002\u0004\u0006\u1002\u0005\u0007\u1004\u0006\u0008\u1001\u0007"

    .line 93
    .line 94
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 95
    .line 96
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0

    .line 101
    :cond_64
    const/4 p0, 0x1

    .line 102
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    return-object p0
.end method

.method public getIndexSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->indexSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getLiteIndexHitBufferSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->liteIndexHitBufferSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getLiteIndexLexiconSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->liteIndexLexiconSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getMainIndexBlockSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexBlockSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getMainIndexLexiconSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexLexiconSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getMainIndexStorageSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->mainIndexStorageSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getMinFreeFraction()F
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->minFreeFraction_:F

    .line 2
    .line 3
    return p0
.end method

.method public getNumBlocks()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->numBlocks_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasIndexSize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public hasLiteIndexHitBufferSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasLiteIndexLexiconSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasMainIndexBlockSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasMainIndexLexiconSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasMainIndexStorageSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasMinFreeFraction()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasNumBlocks()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method
