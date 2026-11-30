.class public final Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RESULT_SPEC_FIELD_NUMBER:I = 0x3

.field public static final SCORING_SPEC_FIELD_NUMBER:I = 0x2

.field public static final SEARCH_SPEC_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private resultSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

.field private scoringSpec_:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

.field private searchSpec_:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;


# direct methods
.method public static bridge synthetic -$$Nest$msetResultSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->setResultSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetScoringSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->setScoringSpec(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetSearchSpec(Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;Lcom/android/server/appsearch/icing/proto/SearchSpecProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->setSearchSpec(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setResultSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->resultSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x4

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setScoringSpec(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->scoringSpec_:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x2

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setSearchSpec(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->searchSpec_:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_59

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_44

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3e

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_36

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_33

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_31

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_30

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2c

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception p0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit p1

    .line 46
    return-object p0

    .line 47
    :goto_2e
    monitor-exit p1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw p0

    .line 49
    :cond_30
    return-object p0

    .line 50
    :cond_31
    const/4 p0, 0x0

    .line 51
    throw p0

    .line 52
    :cond_33
    sget-object p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_36
    new-instance p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto$Builder;

    .line 56
    .line 57
    sget-object p1, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 58
    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3e
    new-instance p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 64
    .line 65
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    const-string p0, "bitField0_"

    .line 70
    .line 71
    const-string p1, "searchSpec_"

    .line 72
    .line 73
    const-string v0, "scoringSpec_"

    .line 74
    .line 75
    const-string v1, "resultSpec_"

    .line 76
    .line 77
    filled-new-array {p0, p1, v0, v1}, [Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u1009\u0002"

    .line 82
    .line 83
    sget-object v0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;

    .line 84
    .line 85
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :cond_59
    const/4 p0, 0x1

    .line 91
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    return-object p0
.end method

.method public getResultSpec()Lcom/android/server/appsearch/icing/proto/ResultSpecProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->resultSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getScoringSpec()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->scoringSpec_:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getSearchSpec()Lcom/android/server/appsearch/icing/proto/SearchSpecProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->searchSpec_:Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public hasResultSpec()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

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

.method public hasScoringSpec()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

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

.method public hasSearchSpec()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/JoinSpecProto$NestedSpecProto;->bitField0_:I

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
