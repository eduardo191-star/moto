.class public final Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

.field public static final NAMESPACE_FIELD_NUMBER:I = 0x1

.field public static final NUM_ALIVE_DOCUMENTS_FIELD_NUMBER:I = 0x2

.field public static final NUM_ALIVE_DOCUMENTS_USAGE_TYPE1_FIELD_NUMBER:I = 0x4

.field public static final NUM_ALIVE_DOCUMENTS_USAGE_TYPE2_FIELD_NUMBER:I = 0x5

.field public static final NUM_ALIVE_DOCUMENTS_USAGE_TYPE3_FIELD_NUMBER:I = 0x6

.field public static final NUM_EXPIRED_DOCUMENTS_FIELD_NUMBER:I = 0x3

.field public static final NUM_EXPIRED_DOCUMENTS_USAGE_TYPE1_FIELD_NUMBER:I = 0x7

.field public static final NUM_EXPIRED_DOCUMENTS_USAGE_TYPE2_FIELD_NUMBER:I = 0x8

.field public static final NUM_EXPIRED_DOCUMENTS_USAGE_TYPE3_FIELD_NUMBER:I = 0x9

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private namespace_:Ljava/lang/String;

.field private numAliveDocumentsUsageType1_:I

.field private numAliveDocumentsUsageType2_:I

.field private numAliveDocumentsUsageType3_:I

.field private numAliveDocuments_:I

.field private numExpiredDocumentsUsageType1_:I

.field private numExpiredDocumentsUsageType2_:I

.field private numExpiredDocumentsUsageType3_:I

.field private numExpiredDocuments_:I


# direct methods
.method public static bridge synthetic -$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->setNamespace(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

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
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->namespace_:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setNamespace(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->namespace_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setNumAliveDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumAliveDocumentsUsageType1(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType1_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumAliveDocumentsUsageType2(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType2_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumAliveDocumentsUsageType3(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType3_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocumentsUsageType1(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType1_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocumentsUsageType2(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType2_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocumentsUsageType3(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType3_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 12

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_66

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "namespace_"

    .line 73
    .line 74
    const-string v2, "numAliveDocuments_"

    .line 75
    .line 76
    const-string v3, "numExpiredDocuments_"

    .line 77
    .line 78
    const-string v4, "numAliveDocumentsUsageType1_"

    .line 79
    .line 80
    const-string v5, "numAliveDocumentsUsageType2_"

    .line 81
    .line 82
    const-string v6, "numAliveDocumentsUsageType3_"

    .line 83
    .line 84
    const-string v7, "numExpiredDocumentsUsageType1_"

    .line 85
    .line 86
    const-string v8, "numExpiredDocumentsUsageType2_"

    .line 87
    .line 88
    const-string v9, "numExpiredDocumentsUsageType3_"

    .line 89
    .line 90
    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    const-string p1, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1004\u0008"

    .line 95
    .line 96
    sget-object v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 97
    .line 98
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0

    .line 103
    :cond_66
    const/4 p0, 0x1

    .line 104
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->namespace_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNumAliveDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumAliveDocumentsUsageType1()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType1_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumAliveDocumentsUsageType2()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType2_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumAliveDocumentsUsageType3()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numAliveDocumentsUsageType3_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocumentsUsageType1()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType1_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocumentsUsageType2()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType2_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocumentsUsageType3()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->numExpiredDocumentsUsageType3_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasNamespace()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumAliveDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumAliveDocumentsUsageType1()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumAliveDocumentsUsageType2()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumAliveDocumentsUsageType3()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumExpiredDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumExpiredDocumentsUsageType1()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumExpiredDocumentsUsageType2()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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

.method public hasNumExpiredDocumentsUsageType3()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->bitField0_:I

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
