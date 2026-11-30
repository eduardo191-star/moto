.class public final Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

.field public static final MAX_RESULTS_TO_RETRIEVE_FROM_PAGE_FIELD_NUMBER:I = 0x2

.field public static final NEXT_PAGE_TOKEN_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private maxResultsToRetrieveFromPage_:I

.field private nextPageToken_:J


# direct methods
.method public static bridge synthetic -$$Nest$msetMaxResultsToRetrieveFromPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->setMaxResultsToRetrieveFromPage(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNextPageToken(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->setNextPageToken(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const v0, 0x7fffffff

    .line 5
    .line 6
    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->maxResultsToRetrieveFromPage_:I

    .line 8
    .line 9
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setMaxResultsToRetrieveFromPage(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->maxResultsToRetrieveFromPage_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNextPageToken(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->nextPageToken_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_57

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_30

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2c

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_36
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto$Builder;

    .line 56
    .line 57
    sget-object p1, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 58
    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3e
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 64
    .line 65
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    const-string p0, "bitField0_"

    .line 70
    .line 71
    const-string p1, "nextPageToken_"

    .line 72
    .line 73
    const-string v0, "maxResultsToRetrieveFromPage_"

    .line 74
    .line 75
    filled-new-array {p0, p1, v0}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1002\u0000\u0002\u1004\u0001"

    .line 80
    .line 81
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 82
    .line 83
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0

    .line 88
    :cond_57
    const/4 p0, 0x1

    .line 89
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0
.end method

.method public getMaxResultsToRetrieveFromPage()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->maxResultsToRetrieveFromPage_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNextPageToken()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->nextPageToken_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasMaxResultsToRetrieveFromPage()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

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

.method public hasNextPageToken()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->bitField0_:I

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
