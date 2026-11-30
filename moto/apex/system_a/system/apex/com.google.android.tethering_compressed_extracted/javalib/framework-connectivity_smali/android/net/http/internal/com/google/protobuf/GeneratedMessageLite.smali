.class public abstract Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.super Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$SerializedForm;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;,
        Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessageOrBuilder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "TMessageType;TBuilderType;>;BuilderType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "TMessageType;TBuilderType;>;>",
        "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<",
        "TMessageType;TBuilderType;>;"
    }
.end annotation


# static fields
.field private static final blacklist MEMOIZED_SERIALIZED_SIZE_MASK:I = 0x7fffffff

.field private static final blacklist MUTABLE_FLAG_MASK:I = -0x80000000

.field static final blacklist UNINITIALIZED_HASH_CODE:I = 0x0

.field static final blacklist UNINITIALIZED_SERIALIZED_SIZE:I = 0x7fffffff

.field private static blacklist defaultInstanceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "**>;>;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist memoizedSerializedSize:I

.field protected blacklist unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcheckIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Z)Z
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smparsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 357
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;-><init>()V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 67
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private static blacklist checkIsLite(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
            "TMessageType;TBuilderType;>;BuilderType:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableBuilder<",
            "TMessageType;TBuilderType;>;T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "TMessageType;TT;>;)",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "TMessageType;TT;>;"
        }
    .end annotation

    .line 1474
    .local p0, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<TMessageType;TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ExtensionLite;->isLite()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1478
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    return-object v0

    .line 1475
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Expected a lite extension."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1669
    .local p0, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    if-eqz p0, :cond_17

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_17

    .line 1670
    :cond_9
    nop

    .line 1671
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newUninitializedMessageException()Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    move-result-object v0

    .line 1672
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    .line 1673
    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1675
    :cond_17
    :goto_17
    return-object p0
.end method

.method private blacklist computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)I"
        }
    .end annotation

    .line 344
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    .local p1, "nullableSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    if-nez p1, :cond_f

    .line 345
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 347
    :cond_f
    nop

    .line 348
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result v0

    .line 347
    return v0
.end method

.method protected static blacklist emptyBooleanList()Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;
    .registers 1

    .line 1539
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist emptyDoubleList()Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;
    .registers 1

    .line 1530
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist emptyFloatList()Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;
    .registers 1

    .line 1521
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist emptyIntList()Landroid/net/http/internal/com/google/protobuf/Internal$IntList;
    .registers 1

    .line 1503
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist emptyLongList()Landroid/net/http/internal/com/google/protobuf/Internal$LongList;
    .registers 1

    .line 1512
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist emptyProtobufList()Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">()",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "TE;>;"
        }
    .end annotation

    .line 1548
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ProtobufArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/ProtobufArrayList;

    move-result-object v0

    return-object v0
.end method

.method private blacklist ensureUnknownFieldsInitialized()V
    .registers 3

    .line 175
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_e

    .line 176
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->newInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 178
    :cond_e
    return-void
.end method

.method static blacklist getDefaultInstance(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "**>;>(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 362
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 363
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    if-nez v0, :cond_2a

    .line 367
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_16} :catch_21

    .line 370
    nop

    .line 371
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    goto :goto_2a

    .line 368
    :catch_21
    move-exception v1

    .line 369
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Class initialization cannot fail."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 373
    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    :cond_2a
    :goto_2a
    if-nez v0, :cond_44

    .line 376
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 378
    if-eqz v0, :cond_3e

    .line 381
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_44

    .line 379
    :cond_3e
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 383
    :cond_44
    :goto_44
    return-object v0
.end method

.method static varargs blacklist getMethodOrDie(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 7
    .param p0, "clazz"    # Ljava/lang/Class;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 1241
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 1242
    :catch_5
    move-exception v0

    .line 1243
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Generated message class \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1244
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" missing method \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\"."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static varargs blacklist invokeOrDie(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .param p0, "method"    # Ljava/lang/reflect/Method;
    .param p1, "object"    # Ljava/lang/Object;
    .param p2, "params"    # [Ljava/lang/Object;

    .line 1252
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_22
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 1256
    :catch_5
    move-exception v0

    .line 1257
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 1258
    .local v1, "cause":Ljava/lang/Throwable;
    instance-of v2, v1, Ljava/lang/RuntimeException;

    if-nez v2, :cond_1e

    .line 1260
    instance-of v2, v1, Ljava/lang/Error;

    if-eqz v2, :cond_16

    .line 1261
    move-object v2, v1

    check-cast v2, Ljava/lang/Error;

    throw v2

    .line 1263
    :cond_16
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Unexpected exception thrown by generated accessor method."

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 1259
    :cond_1e
    move-object v2, v1

    check-cast v2, Ljava/lang/RuntimeException;

    throw v2

    .line 1253
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    .end local v1    # "cause":Ljava/lang/Throwable;
    :catch_22
    move-exception v0

    .line 1254
    .local v0, "e":Ljava/lang/IllegalAccessException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t use Java reflection to implement protocol message reflection."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static final blacklist isInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Z)Z
    .registers 7
    .param p1, "shouldMemoize"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;Z)Z"
        }
    .end annotation

    .line 1484
    .local p0, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_MEMOIZED_IS_INITIALIZED:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 1485
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    .line 1486
    .local v0, "memoizedIsInitialized":B
    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    .line 1487
    return v2

    .line 1489
    :cond_11
    if-nez v0, :cond_15

    .line 1490
    const/4 v1, 0x0

    return v1

    .line 1492
    :cond_15
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v2

    invoke-interface {v2, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v2

    .line 1493
    .local v2, "isInitialized":Z
    if-eqz p1, :cond_2d

    .line 1495
    sget-object v3, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->SET_MEMOIZED_IS_INITIALIZED:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 1497
    if-eqz v2, :cond_29

    move-object v4, p0

    goto :goto_2a

    :cond_29
    move-object v4, v1

    .line 1496
    :goto_2a
    invoke-virtual {p0, v3, v4, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1499
    :cond_2d
    return v2
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;)Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;
    .registers 3
    .param p0, "list"    # Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;

    .line 1543
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;->size()I

    move-result v0

    .line 1544
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$BooleanList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;)Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;
    .registers 3
    .param p0, "list"    # Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;

    .line 1534
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;->size()I

    move-result v0

    .line 1535
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;)Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;
    .registers 3
    .param p0, "list"    # Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;

    .line 1525
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;->size()I

    move-result v0

    .line 1526
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$IntList;)Landroid/net/http/internal/com/google/protobuf/Internal$IntList;
    .registers 3
    .param p0, "list"    # Landroid/net/http/internal/com/google/protobuf/Internal$IntList;

    .line 1507
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$IntList;->size()I

    move-result v0

    .line 1508
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$IntList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$IntList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$LongList;)Landroid/net/http/internal/com/google/protobuf/Internal$LongList;
    .registers 3
    .param p0, "list"    # Landroid/net/http/internal/com/google/protobuf/Internal$LongList;

    .line 1516
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$LongList;->size()I

    move-result v0

    .line 1517
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$LongList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$LongList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "TE;>;)",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "TE;>;"
        }
    .end annotation

    .line 1552
    .local p0, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<TE;>;"
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->size()I

    move-result v0

    .line 1553
    .local v0, "size":I
    mul-int/lit8 v1, v0, 0x2

    invoke-interface {p0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    return-object v1
.end method

.method protected static blacklist newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p0, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p1, "info"    # Ljava/lang/String;
    .param p2, "objects"    # [Ljava/lang/Object;

    .line 399
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/RawMessageInfo;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist newRepeatedGeneratedExtension(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ZLjava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 13
    .param p1, "messageDefaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p3, "number"    # I
    .param p4, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p5, "isPacked"    # Z
    .param p6, "singularType"    # Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ContainingType::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Type:",
            "Ljava/lang/Object;",
            ">(TContainingType;",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
            "*>;I",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "Z",
            "Ljava/lang/Class;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "TContainingType;TType;>;"
        }
    .end annotation

    .line 1163
    .local p0, "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local p2, "enumTypeMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    move-object v1, p2

    .end local p2    # "enumTypeMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    .local v1, "enumTypeMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ProtobufArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/ProtobufArrayList;

    move-result-object p2

    .line 1164
    .local p2, "emptyList":Ljava/lang/Object;, "TType;"
    move v2, p3

    move-object p3, p1

    move-object p1, p0

    .end local p0    # "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local v2, "number":I
    .local p1, "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local p3, "messageDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    new-instance p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    const/4 v4, 0x1

    move-object v3, p4

    move v5, p5

    .end local p4    # "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .end local p5    # "isPacked":Z
    .local v3, "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .local v5, "isPacked":Z
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;-><init>(Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ZZ)V

    move-object p5, p6

    move-object p4, v0

    .end local p6    # "singularType":Ljava/lang/Class;
    .local p5, "singularType":Ljava/lang/Class;
    invoke-direct/range {p0 .. p5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;Ljava/lang/Class;)V

    return-object p0
.end method

.method public static blacklist newSingularGeneratedExtension(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 13
    .param p2, "messageDefaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p4, "number"    # I
    .param p5, "type"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p6, "singularType"    # Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ContainingType::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Type:",
            "Ljava/lang/Object;",
            ">(TContainingType;TType;",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
            "*>;I",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "Ljava/lang/Class;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "TContainingType;TType;>;"
        }
    .end annotation

    .line 1143
    .local p0, "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local p1, "defaultValue":Ljava/lang/Object;, "TType;"
    .local p3, "enumTypeMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    move-object v1, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .end local p0    # "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local v1, "enumTypeMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    .local p1, "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    .local p2, "defaultValue":Ljava/lang/Object;, "TType;"
    .local p3, "messageDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    new-instance p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p4

    move-object v3, p5

    .end local p4    # "number":I
    .end local p5    # "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .local v2, "number":I
    .local v3, "type":Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;-><init>(Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;ZZ)V

    move-object p5, p6

    move-object p4, v0

    .end local p6    # "singularType":Ljava/lang/Class;
    .local p5, "singularType":Ljava/lang/Class;
    invoke-direct/range {p0 .. p5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;Ljava/lang/Class;)V

    return-object p0
.end method

.method protected static blacklist parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/io/InputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1771
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1773
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    .line 1772
    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1771
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1780
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1781
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1780
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1695
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1696
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1695
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1703
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1758
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1765
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/io/InputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1740
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1743
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 1744
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    .line 1741
    invoke-static {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1740
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1751
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1752
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1751
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .param p1, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/nio/ByteBuffer;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1689
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 4
    .param p1, "data"    # Ljava/nio/ByteBuffer;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/nio/ByteBuffer;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1682
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    nop

    .line 1683
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1682
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 5
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;[B)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1724
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    array-length v0, p1

    .line 1726
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    .line 1725
    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1724
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 5
    .param p1, "data"    # [B
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;[B",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1733
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    array-length v0, p1

    .line 1734
    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1733
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist parsePartialDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 9
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1789
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 1790
    .local v0, "firstByte":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    .line 1791
    const/4 v1, 0x0

    return-object v1

    .line 1793
    :cond_9
    invoke-static {v0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readRawVarint32(ILjava/io/InputStream;)I

    move-result v1
    :try_end_d
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_d} :catch_2e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_27

    .line 1801
    .end local v0    # "firstByte":I
    .local v1, "size":I
    nop

    .line 1802
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder$LimitedInputStream;

    invoke-direct {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder$LimitedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 1803
    .local v0, "limitedInput":Ljava/io/InputStream;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v2

    .line 1804
    .local v2, "codedInput":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-static {p0, v2, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v3

    .line 1806
    .local v3, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    const/4 v4, 0x0

    :try_start_1c
    invoke-virtual {v2, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_1f
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_1c .. :try_end_1f} :catch_21

    .line 1809
    nop

    .line 1810
    return-object v3

    .line 1807
    :catch_21
    move-exception v4

    .line 1808
    .local v4, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v4, v3}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v5

    throw v5

    .line 1799
    .end local v0    # "limitedInput":Ljava/io/InputStream;
    .end local v1    # "size":I
    .end local v2    # "codedInput":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local v3    # "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    .end local v4    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :catch_27
    move-exception v0

    .line 1800
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 1794
    .end local v0    # "e":Ljava/io/IOException;
    :catch_2e
    move-exception v0

    .line 1795
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1796
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object v0, v1

    .line 1798
    :cond_3b
    throw v0
.end method

.method private static blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 7
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1711
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedInput()Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 1712
    .local v0, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    .line 1714
    .local v1, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    const/4 v2, 0x0

    :try_start_9
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_c
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_9 .. :try_end_c} :catch_e

    .line 1717
    nop

    .line 1718
    return-object v1

    .line 1715
    :catch_e
    move-exception v2

    .line 1716
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method protected static blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1658
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method static blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 6
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1593
    .local p0, "instance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 1597
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    :try_start_4
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 1598
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStreamReader;->forCodedInput(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStreamReader;

    move-result-object v2

    invoke-interface {v1, v0, v2, p2}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 1599
    invoke-interface {v1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_16
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_4 .. :try_end_16} :catch_4d
    .catch Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException; {:try_start_4 .. :try_end_16} :catch_43
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_16} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_16} :catch_18

    .line 1617
    .end local v1    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    nop

    .line 1618
    return-object v0

    .line 1612
    :catch_18
    move-exception v1

    .line 1613
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz v2, :cond_28

    .line 1614
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    throw v2

    .line 1616
    :cond_28
    throw v1

    .line 1607
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :catch_29
    move-exception v1

    .line 1608
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz v2, :cond_39

    .line 1609
    invoke-virtual {v1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    throw v2

    .line 1611
    :cond_39
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {v2, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1605
    .end local v1    # "e":Ljava/io/IOException;
    :catch_43
    move-exception v1

    .line 1606
    .local v1, "e":Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1600
    .end local v1    # "e":Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;
    :catch_4d
    move-exception v1

    .line 1601
    .local v1, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 1602
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object v1, v2

    .line 1604
    :cond_5a
    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method private static blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 11
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TT;*>;>(TT;[BII",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1629
    .local p0, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    if-nez p3, :cond_3

    .line 1630
    return-object p0

    .line 1632
    :cond_3
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    .line 1634
    .local v1, "result":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    :try_start_7
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 1635
    .local v0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    add-int v4, p2, p3

    new-instance v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    invoke-direct {v5, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;-><init>(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_16
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_7 .. :try_end_16} :catch_63
    .catch Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException; {:try_start_7 .. :try_end_16} :catch_56
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_16} :catch_39
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7 .. :try_end_16} :catch_2c

    move-object v2, p1

    move v3, p2

    .end local p1    # "input":[B
    .end local p2    # "offset":I
    .local v2, "input":[B
    .local v3, "offset":I
    :try_start_18
    invoke-interface/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)V

    .line 1637
    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_1e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_18 .. :try_end_1e} :catch_29
    .catch Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException; {:try_start_18 .. :try_end_1e} :catch_26
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1e} :catch_23
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_18 .. :try_end_1e} :catch_20

    .line 1652
    .end local v0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    nop

    .line 1653
    return-object v1

    .line 1650
    :catch_20
    move-exception v0

    move-object p1, v0

    goto :goto_30

    .line 1645
    :catch_23
    move-exception v0

    move-object p1, v0

    goto :goto_3d

    .line 1643
    :catch_26
    move-exception v0

    move-object p1, v0

    goto :goto_5a

    .line 1638
    :catch_29
    move-exception v0

    move-object p1, v0

    goto :goto_67

    .line 1650
    .end local v2    # "input":[B
    .end local v3    # "offset":I
    .restart local p1    # "input":[B
    .restart local p2    # "offset":I
    :catch_2c
    move-exception v0

    move-object v2, p1

    move v3, p2

    move-object p1, v0

    .line 1651
    .end local p2    # "offset":I
    .restart local v2    # "input":[B
    .restart local v3    # "offset":I
    .local p1, "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_30
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    throw p2

    .line 1645
    .end local v2    # "input":[B
    .end local v3    # "offset":I
    .local p1, "input":[B
    .restart local p2    # "offset":I
    :catch_39
    move-exception v0

    move-object v2, p1

    move v3, p2

    move-object p1, v0

    .line 1646
    .end local p2    # "offset":I
    .restart local v2    # "input":[B
    .restart local v3    # "offset":I
    .local p1, "e":Ljava/io/IOException;
    :goto_3d
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    instance-of p2, p2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz p2, :cond_4c

    .line 1647
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    check-cast p2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    throw p2

    .line 1649
    :cond_4c
    new-instance p2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p2, p1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    throw p2

    .line 1643
    .end local v2    # "input":[B
    .end local v3    # "offset":I
    .local p1, "input":[B
    .restart local p2    # "offset":I
    :catch_56
    move-exception v0

    move-object v2, p1

    move v3, p2

    move-object p1, v0

    .line 1644
    .end local p2    # "offset":I
    .restart local v2    # "input":[B
    .restart local v3    # "offset":I
    .local p1, "e":Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;
    :goto_5a
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    throw p2

    .line 1638
    .end local v2    # "input":[B
    .end local v3    # "offset":I
    .local p1, "input":[B
    .restart local p2    # "offset":I
    :catch_63
    move-exception v0

    move-object v2, p1

    move v3, p2

    move-object p1, v0

    .line 1639
    .end local p2    # "offset":I
    .restart local v2    # "input":[B
    .restart local v3    # "offset":I
    .local p1, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :goto_67
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result p2

    if-eqz p2, :cond_73

    .line 1640
    new-instance p2, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p2, p1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object p1, p2

    .line 1642
    :cond_73
    invoke-virtual {p1, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    throw p2
.end method

.method protected static blacklist registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "**>;>(",
            "Ljava/lang/Class<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 393
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TT;"
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 394
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    return-void
.end method


# virtual methods
.method blacklist buildMessageInfo()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 354
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->BUILD_MESSAGE_INFO:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method blacklist clearMemoizedHashCode()V
    .registers 2

    .line 86
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedHashCode:I

    .line 87
    return-void
.end method

.method blacklist clearMemoizedSerializedSize()V
    .registers 2

    .line 288
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    .line 289
    return-void
.end method

.method blacklist computeHashCode()I
    .registers 2

    .line 147
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->hashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method protected final blacklist createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType2:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TMessageType2;TBuilderType2;>;BuilderType2:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
            "TMessageType2;TBuilderType2;>;>()TBuilderType2;"
        }
    .end annotation

    .line 218
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object v0
.end method

.method protected final blacklist createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType2:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
            "TMessageType2;TBuilderType2;>;BuilderType2:",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
            "TMessageType2;TBuilderType2;>;>(TMessageType2;)TBuilderType2;"
        }
    .end annotation

    .line 225
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    .local p1, "prototype":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType2;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method protected abstract blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "other"    # Ljava/lang/Object;

    .line 154
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    if-ne p0, p1, :cond_4

    .line 155
    const/4 v0, 0x1

    return v0

    .line 158
    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    .line 159
    return v0

    .line 162
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_13

    .line 163
    return v0

    .line 166
    :cond_13
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-interface {v0, p0, v1}, Landroid/net/http/internal/com/google/protobuf/Schema;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final blacklist getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 102
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_DEFAULT_INSTANCE:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic blacklist getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method blacklist getMemoizedHashCode()I
    .registers 2

    .line 78
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedHashCode:I

    return v0
.end method

.method blacklist getMemoizedSerializedSize()I
    .registers 3

    .line 293
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    return v0
.end method

.method public final blacklist getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "TMessageType;>;"
        }
    .end annotation

    .line 96
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_PARSER:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Parser;

    return-object v0
.end method

.method public blacklist getSerializedSize()I
    .registers 2

    .line 339
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    return v0
.end method

.method blacklist getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 6
    .param p1, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 315
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 317
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    .line 318
    .local v0, "size":I
    if-ltz v0, :cond_d

    .line 321
    return v0

    .line 319
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "serialized size must be non-negative, was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 325
    .end local v0    # "size":I
    :cond_26
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_34

    .line 326
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result v0

    return v0

    .line 330
    :cond_34
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    .line 331
    .restart local v0    # "size":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    .line 332
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 135
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 136
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result v0

    return v0

    .line 139
    :cond_b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->hashCodeIsNotMemoized()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 140
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->setMemoizedHashCode(I)V

    .line 143
    :cond_18
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result v0

    return v0
.end method

.method blacklist hashCodeIsNotMemoized()Z
    .registers 2

    .line 90
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public final blacklist isInitialized()Z
    .registers 2

    .line 230
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Z)Z

    move-result v0

    return v0
.end method

.method blacklist isMutable()Z
    .registers 3

    .line 70
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method protected blacklist makeImmutable()V
    .registers 2

    .line 209
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 210
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 211
    return-void
.end method

.method blacklist markImmutable()V
    .registers 3

    .line 74
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 75
    return-void
.end method

.method protected blacklist mergeLengthDelimitedField(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 203
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->ensureUnknownFieldsInitialized()V

    .line 204
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mergeLengthDelimitedField(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 205
    return-void
.end method

.method protected final blacklist mergeUnknownFields(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;)V
    .registers 3
    .param p1, "unknownFields"    # Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 408
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-static {v0, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mutableCopyOf(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 409
    return-void
.end method

.method protected blacklist mergeVarintField(II)V
    .registers 4
    .param p1, "tag"    # I
    .param p2, "value"    # I

    .line 197
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->ensureUnknownFieldsInitialized()V

    .line 198
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mergeVarintField(II)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    .line 199
    return-void
.end method

.method public final blacklist newBuilderForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TBuilderType;"
        }
    .end annotation

    .line 108
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object v0
.end method

.method public bridge synthetic blacklist newBuilderForType()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 2

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method blacklist newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 113
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_MUTABLE_INSTANCE:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method protected blacklist parseUnknownField(ILandroid/net/http/internal/com/google/protobuf/CodedInputStream;)Z
    .registers 5
    .param p1, "tag"    # I
    .param p2, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_9

    .line 188
    const/4 v0, 0x0

    return v0

    .line 191
    :cond_9
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->ensureUnknownFieldsInitialized()V

    .line 192
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->mergeFieldFrom(ILandroid/net/http/internal/com/google/protobuf/CodedInputStream;)Z

    move-result v0

    return v0
.end method

.method blacklist setMemoizedHashCode(I)V
    .registers 2
    .param p1, "value"    # I

    .line 82
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedHashCode:I

    .line 83
    return-void
.end method

.method blacklist setMemoizedSerializedSize(I)V
    .registers 5
    .param p1, "size"    # I

    .line 298
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    if-ltz p1, :cond_f

    .line 301
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    const v1, 0x7fffffff

    and-int/2addr v1, p1

    or-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 303
    return-void

    .line 299
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "serialized size must be non-negative, was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final blacklist toBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TBuilderType;"
        }
    .end annotation

    .line 236
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    .line 237
    .local v0, "builder":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "TBuilderType;"
    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic blacklist toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 2

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 130
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/MessageLiteToString;->toString(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 4
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<TMessageType;TBuilderType;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    .line 308
    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 309
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;->forCodedOutput(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Landroid/net/http/internal/com/google/protobuf/CodedOutputStreamWriter;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Landroid/net/http/internal/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 310
    return-void
.end method
