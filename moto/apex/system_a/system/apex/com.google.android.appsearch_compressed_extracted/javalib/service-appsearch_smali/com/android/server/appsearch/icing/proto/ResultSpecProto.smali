.class public final Lcom/android/server/appsearch/icing/proto/ResultSpecProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DEBUG_INFO_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

.field public static final MAX_JOINED_CHILDREN_PER_PARENT_TO_RETURN_FIELD_NUMBER:I = 0x8

.field public static final NUM_PER_PAGE_FIELD_NUMBER:I = 0x1

.field public static final NUM_TOTAL_BYTES_PER_PAGE_THRESHOLD_FIELD_NUMBER:I = 0x6

.field public static final NUM_TO_SCORE_FIELD_NUMBER:I = 0x9

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RESULT_GROUPINGS_FIELD_NUMBER:I = 0x5

.field public static final RESULT_GROUP_TYPE_FIELD_NUMBER:I = 0x7

.field public static final SNIPPET_SPEC_FIELD_NUMBER:I = 0x3

.field public static final TYPE_PROPERTY_MASKS_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private debugInfo_:Z

.field private maxJoinedChildrenPerParentToReturn_:I

.field private numPerPage_:I

.field private numToScore_:I

.field private numTotalBytesPerPageThreshold_:I

.field private resultGroupType_:I

.field private resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private snippetSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

.field private typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMaxJoinedChildrenPerParentToReturn(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setMaxJoinedChildrenPerParentToReturn(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumPerPage(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setNumPerPage(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumToScore(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V
    .registers 2

    .line 1
    const v0, 0x7fffffff

    .line 2
    .line 3
    .line 4
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setNumToScore(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumTotalBytesPerPageThreshold(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setNumTotalBytesPerPageThreshold(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetResultGroupType(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setResultGroupType(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetSnippetSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->setSnippetSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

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
    const/16 v0, 0xa

    .line 5
    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numPerPage_:I

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    const v0, 0x7fffffff

    .line 15
    .line 16
    .line 17
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numTotalBytesPerPageThreshold_:I

    .line 18
    .line 19
    const/16 v0, 0x7530

    .line 20
    .line 21
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numToScore_:I

    .line 22
    .line 23
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ResultSpecProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setDebugInfo(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->debugInfo_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setMaxJoinedChildrenPerParentToReturn(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->maxJoinedChildrenPerParentToReturn_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumPerPage(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numPerPage_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumToScore(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numToScore_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumTotalBytesPerPageThreshold(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numTotalBytesPerPageThreshold_:I

    .line 8
    .line 9
    return-void
.end method

.method private setResultGroupType(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x10

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setSnippetSpec(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->snippetSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x4

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 15

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_6c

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "numPerPage_"

    .line 73
    .line 74
    const-string v2, "debugInfo_"

    .line 75
    .line 76
    const-string v3, "snippetSpec_"

    .line 77
    .line 78
    const-string v4, "typePropertyMasks_"

    .line 79
    .line 80
    const-class v5, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 81
    .line 82
    const-string v6, "resultGroupings_"

    .line 83
    .line 84
    const-class v7, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;

    .line 85
    .line 86
    const-string v8, "numTotalBytesPerPageThreshold_"

    .line 87
    .line 88
    const-string v9, "resultGroupType_"

    .line 89
    .line 90
    sget-object v10, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType$ResultGroupingTypeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType$ResultGroupingTypeVerifier;

    .line 91
    .line 92
    const-string v11, "maxJoinedChildrenPerParentToReturn_"

    .line 93
    .line 94
    const-string v12, "numToScore_"

    .line 95
    .line 96
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string p1, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0002\u0000\u0001\u1004\u0000\u0002\u1007\u0001\u0003\u1009\u0002\u0004\u001b\u0005\u001b\u0006\u1004\u0003\u0007\u180c\u0004\u0008\u1004\u0005\t\u1004\u0006"

    .line 101
    .line 102
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 103
    .line 104
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_6c
    const/4 p0, 0x1

    .line 110
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public getDebugInfo()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->debugInfo_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getMaxJoinedChildrenPerParentToReturn()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->maxJoinedChildrenPerParentToReturn_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumPerPage()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numPerPage_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumToScore()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numToScore_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumTotalBytesPerPageThreshold()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->numTotalBytesPerPageThreshold_:I

    .line 2
    .line 3
    return p0
.end method

.method public getResultGroupType()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;->NONE:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGroupingType;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getResultGroupingsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getResultGroupingsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getResultGroupingsOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->resultGroupings_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSnippetSpec()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->snippetSpec_:Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$SnippetSpecProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getTypePropertyMasksCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getTypePropertyMasksList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/TypePropertyMask;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTypePropertyMasksOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->typePropertyMasks_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasDebugInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasMaxJoinedChildrenPerParentToReturn()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasNumPerPage()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasNumToScore()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasNumTotalBytesPerPageThreshold()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasResultGroupType()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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

.method public hasSnippetSpec()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->bitField0_:I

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
