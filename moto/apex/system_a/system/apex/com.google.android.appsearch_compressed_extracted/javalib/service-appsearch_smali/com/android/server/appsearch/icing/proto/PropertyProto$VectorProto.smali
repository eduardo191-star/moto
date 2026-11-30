.class public final Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

.field public static final MODEL_SIGNATURE_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final VALUES_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private modelSignature_:Ljava/lang/String;

.field private valuesMemoizedSerializedSize:I

.field private values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;


# direct methods
.method public static -$$Nest$maddValues(Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;F)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_15

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 11
    .line 12
    iget v1, v0, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size:I

    .line 13
    .line 14
    mul-int/lit8 v1, v1, 0x2

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 23
    .line 24
    check-cast p0, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 25
    .line 26
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->addFloat(F)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetModelSignature(Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->setModelSignature(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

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
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->valuesMemoizedSerializedSize:I

    .line 6
    .line 7
    sget-object v0, Lcom/android/server/appsearch/protobuf/FloatArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->modelSignature_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setModelSignature(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->modelSignature_:Ljava/lang/String;

    .line 11
    .line 12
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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_30

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2c

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 53
    .line 54
    return-object p0

    .line 55
    :cond_36
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto$Builder;

    .line 56
    .line 57
    sget-object p1, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 58
    .line 59
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3e
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 64
    .line 65
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_44
    const-string p0, "bitField0_"

    .line 70
    .line 71
    const-string p1, "values_"

    .line 72
    .line 73
    const-string v0, "modelSignature_"

    .line 74
    .line 75
    filled-new-array {p0, p1, v0}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001$\u0002\u1008\u0000"

    .line 80
    .line 81
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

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

.method public getModelSignature()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->modelSignature_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getValues(I)F
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->ensureIndexInRange$2(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/FloatArrayList;->array:[F

    .line 9
    .line 10
    aget p0, p0, p1

    .line 11
    .line 12
    return p0
.end method

.method public getValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/FloatArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/FloatArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->values_:Lcom/android/server/appsearch/protobuf/Internal$FloatList;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasModelSignature()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->bitField0_:I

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
