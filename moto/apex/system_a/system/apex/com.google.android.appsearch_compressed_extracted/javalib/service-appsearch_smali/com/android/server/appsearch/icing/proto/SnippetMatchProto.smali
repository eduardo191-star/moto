.class public final Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

.field public static final EXACT_MATCH_BYTE_LENGTH_FIELD_NUMBER:I = 0x3

.field public static final EXACT_MATCH_BYTE_POSITION_FIELD_NUMBER:I = 0x2

.field public static final EXACT_MATCH_UTF16_LENGTH_FIELD_NUMBER:I = 0x7

.field public static final EXACT_MATCH_UTF16_POSITION_FIELD_NUMBER:I = 0x6

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SUBMATCH_BYTE_LENGTH_FIELD_NUMBER:I = 0xa

.field public static final SUBMATCH_UTF16_LENGTH_FIELD_NUMBER:I = 0xb

.field public static final WINDOW_BYTE_LENGTH_FIELD_NUMBER:I = 0x5

.field public static final WINDOW_BYTE_POSITION_FIELD_NUMBER:I = 0x4

.field public static final WINDOW_UTF16_LENGTH_FIELD_NUMBER:I = 0x9

.field public static final WINDOW_UTF16_POSITION_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private exactMatchByteLength_:I

.field private exactMatchBytePosition_:I

.field private exactMatchUtf16Length_:I

.field private exactMatchUtf16Position_:I

.field private submatchByteLength_:I

.field private submatchUtf16Length_:I

.field private windowByteLength_:I

.field private windowBytePosition_:I

.field private windowUtf16Length_:I

.field private windowUtf16Position_:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setExactMatchByteLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchByteLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setExactMatchBytePosition(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchBytePosition_:I

    .line 8
    .line 9
    return-void
.end method

.method private setExactMatchUtf16Length(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchUtf16Length_:I

    .line 8
    .line 9
    return-void
.end method

.method private setExactMatchUtf16Position(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchUtf16Position_:I

    .line 8
    .line 9
    return-void
.end method

.method private setSubmatchByteLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->submatchByteLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setSubmatchUtf16Length(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->submatchUtf16Length_:I

    .line 8
    .line 9
    return-void
.end method

.method private setWindowByteLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowByteLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setWindowBytePosition(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowBytePosition_:I

    .line 8
    .line 9
    return-void
.end method

.method private setWindowUtf16Length(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowUtf16Length_:I

    .line 8
    .line 9
    return-void
.end method

.method private setWindowUtf16Position(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowUtf16Position_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 13

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_68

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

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
    const-string v1, "exactMatchBytePosition_"

    .line 73
    .line 74
    const-string v2, "exactMatchByteLength_"

    .line 75
    .line 76
    const-string v3, "windowBytePosition_"

    .line 77
    .line 78
    const-string v4, "windowByteLength_"

    .line 79
    .line 80
    const-string v5, "exactMatchUtf16Position_"

    .line 81
    .line 82
    const-string v6, "exactMatchUtf16Length_"

    .line 83
    .line 84
    const-string v7, "windowUtf16Position_"

    .line 85
    .line 86
    const-string v8, "windowUtf16Length_"

    .line 87
    .line 88
    const-string v9, "submatchByteLength_"

    .line 89
    .line 90
    const-string v10, "submatchUtf16Length_"

    .line 91
    .line 92
    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    const-string p1, "\u0001\n\u0000\u0001\u0002\u000b\n\u0000\u0000\u0000\u0002\u1004\u0000\u0003\u1004\u0001\u0004\u1004\u0006\u0005\u1004\u0007\u0006\u1004\u0003\u0007\u1004\u0004\u0008\u1004\u0008\t\u1004\t\n\u1004\u0002\u000b\u1004\u0005"

    .line 97
    .line 98
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;

    .line 99
    .line 100
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    return-object p0

    .line 105
    :cond_68
    const/4 p0, 0x1

    .line 106
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    return-object p0
.end method

.method public getExactMatchByteLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchByteLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getExactMatchBytePosition()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchBytePosition_:I

    .line 2
    .line 3
    return p0
.end method

.method public getExactMatchUtf16Length()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchUtf16Length_:I

    .line 2
    .line 3
    return p0
.end method

.method public getExactMatchUtf16Position()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->exactMatchUtf16Position_:I

    .line 2
    .line 3
    return p0
.end method

.method public getSubmatchByteLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->submatchByteLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getSubmatchUtf16Length()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->submatchUtf16Length_:I

    .line 2
    .line 3
    return p0
.end method

.method public getWindowByteLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowByteLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getWindowBytePosition()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowBytePosition_:I

    .line 2
    .line 3
    return p0
.end method

.method public getWindowUtf16Length()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowUtf16Length_:I

    .line 2
    .line 3
    return p0
.end method

.method public getWindowUtf16Position()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->windowUtf16Position_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasExactMatchByteLength()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasExactMatchBytePosition()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasExactMatchUtf16Length()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasExactMatchUtf16Position()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasSubmatchByteLength()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasSubmatchUtf16Length()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasWindowByteLength()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasWindowBytePosition()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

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

.method public hasWindowUtf16Length()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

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

.method public hasWindowUtf16Position()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SnippetMatchProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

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
