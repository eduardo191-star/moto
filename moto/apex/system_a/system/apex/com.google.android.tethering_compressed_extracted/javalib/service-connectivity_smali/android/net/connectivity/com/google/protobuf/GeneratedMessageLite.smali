.class public abstract Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.super Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;,
        Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;,
        Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;,
        Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
    }
.end annotation


# static fields
.field private static final MEMOIZED_SERIALIZED_SIZE_MASK:I = 0x7fffffff

.field private static final MUTABLE_FLAG_MASK:I = -0x80000000

.field static final UNINITIALIZED_HASH_CODE:I = 0x0

.field static final UNINITIALIZED_SERIALIZED_SIZE:I = 0x7fffffff

.field private static defaultInstanceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private memoizedSerializedSize:I

.field protected unknownFields:Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 357
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;-><init>()V

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 67
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->unknownFields:Landroid/net/connectivity/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private static checkMessageInitialized(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    if-eqz p0, :cond_16

    .line 1674
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 1676
    :cond_9
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->newUninitializedMessageException()Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;

    move-result-object v0

    .line 1677
    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    .line 1678
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_16
    :goto_16
    return-object p0
.end method

.method private computeSerializedSize(Landroid/net/connectivity/com/google/protobuf/Schema;)I
    .registers 2

    if-nez p1, :cond_f

    .line 345
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/net/connectivity/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 348
    :cond_f
    invoke-interface {p1, p0}, Landroid/net/connectivity/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected static emptyIntList()Landroid/net/connectivity/com/google/protobuf/Internal$IntList;
    .registers 1

    .line 1508
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->emptyList()Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1553
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/ProtobufArrayList;->emptyList()Landroid/net/connectivity/com/google/protobuf/ProtobufArrayList;

    move-result-object v0

    return-object v0
.end method

.method static getDefaultInstance(Ljava/lang/Class;)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 4

    .line 362
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    if-nez v0, :cond_27

    .line 367
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_16} :catch_1f

    .line 371
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    goto :goto_27

    :catch_1f
    move-exception p0

    .line 369
    const-string v0, "Class initialization cannot fail."

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0

    :cond_27
    :goto_27
    if-nez v0, :cond_41

    .line 376
    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/UnsafeUtil;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 381
    sget-object v1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 379
    :cond_3b
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_41
    return-object v0
.end method

.method static varargs invokeOrDie(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1257
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_20
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 1262
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1263
    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-nez p1, :cond_1d

    .line 1265
    instance-of p1, p0, Ljava/lang/Error;

    if-eqz p1, :cond_15

    .line 1266
    check-cast p0, Ljava/lang/Error;

    throw p0

    .line 1268
    :cond_15
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unexpected exception thrown by generated accessor method."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1264
    :cond_1d
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    :catch_20
    move-exception p0

    .line 1259
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Couldn\'t use Java reflection to implement protocol message reflection."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static final isInitialized(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;Z)Z
    .registers 5

    .line 1489
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_MEMOIZED_IS_INITIALIZED:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    .line 1490
    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    return v2

    :cond_11
    if-nez v0, :cond_15

    const/4 p0, 0x0

    return p0

    .line 1497
    :cond_15
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v0

    if-eqz p1, :cond_2d

    .line 1500
    sget-object p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->SET_MEMOIZED_IS_INITIALIZED:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    if-eqz v0, :cond_29

    move-object v2, p0

    goto :goto_2a

    :cond_29
    move-object v2, v1

    .line 1501
    :goto_2a
    invoke-virtual {p0, p1, v2, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    return v0
.end method

.method protected static mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$IntList;)Landroid/net/connectivity/com/google/protobuf/Internal$IntList;
    .registers 2

    .line 1512
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    .line 1513
    invoke-interface {p0, v0}, Landroid/net/connectivity/com/google/protobuf/Internal$IntList;->mutableCopyWithCapacity(I)Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    move-result-object p0

    return-object p0
.end method

.method protected static mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .registers 2

    .line 1557
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    .line 1558
    invoke-interface {p0, v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    return-object p0
.end method

.method protected static newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 399
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/RawMessageInfo;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/RawMessageInfo;-><init>(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method protected static parseFrom(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 5

    .line 1729
    array-length v0, p1

    .line 1731
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    const/4 v2, 0x0

    .line 1730
    invoke-static {p0, p1, v2, v0, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 1729
    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method private static parsePartialFrom(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;[BIILandroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 11

    if-nez p3, :cond_3

    return-object p0

    .line 1637
    :cond_3
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    .line 1639
    :try_start_7
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    add-int v4, p2, p3

    .line 1640
    new-instance v5, Landroid/net/connectivity/com/google/protobuf/ArrayDecoders$Registers;

    invoke-direct {v5, p4}, Landroid/net/connectivity/com/google/protobuf/ArrayDecoders$Registers;-><init>(Landroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite;)V

    move-object v2, p1

    move v3, p2

    invoke-interface/range {v0 .. v5}, Landroid/net/connectivity/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILandroid/net/connectivity/com/google/protobuf/ArrayDecoders$Registers;)V

    .line 1642
    invoke-interface {v0, v1}, Landroid/net/connectivity/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_1e
    .catch Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException; {:try_start_7 .. :try_end_1e} :catch_25
    .catch Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException; {:try_start_7 .. :try_end_1e} :catch_22
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1e} :catch_1f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7 .. :try_end_1e} :catch_28

    return-object v1

    :catch_1f
    move-exception v0

    move-object p0, v0

    goto :goto_31

    :catch_22
    move-exception v0

    move-object p0, v0

    goto :goto_4a

    :catch_25
    move-exception v0

    move-object p0, v0

    goto :goto_53

    .line 1656
    :catch_28
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1651
    :goto_31
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz p1, :cond_40

    .line 1652
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    throw p0

    .line 1654
    :cond_40
    new-instance p1, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1649
    :goto_4a
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1644
    :goto_53
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result p1

    if-eqz p1, :cond_5f

    .line 1645
    new-instance p1, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object p0, p1

    .line 1647
    :cond_5f
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method protected static registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V
    .registers 3

    .line 393
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 394
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method buildMessageInfo()Ljava/lang/Object;
    .registers 3

    .line 354
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->BUILD_MESSAGE_INFO:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method clearMemoizedHashCode()V
    .registers 2

    const/4 v0, 0x0

    .line 86
    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method clearMemoizedSerializedSize()V
    .registers 2

    const v0, 0x7fffffff

    .line 288
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    return-void
.end method

.method computeHashCode()I
    .registers 2

    .line 147
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Schema;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected final createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3

    .line 218
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object p0
.end method

.method protected abstract dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 162
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_13

    return v0

    .line 166
    :cond_13
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    check-cast p1, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-interface {v0, p0, p1}, Landroid/net/connectivity/com/google/protobuf/Schema;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 102
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_DEFAULT_INSTANCE:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/MessageLite;
    .registers 1

    .line 43
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method getMemoizedHashCode()I
    .registers 1

    .line 78
    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return p0
.end method

.method getMemoizedSerializedSize()I
    .registers 2

    .line 293
    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v0, 0x7fffffff

    and-int/2addr p0, v0

    return p0
.end method

.method public getSerializedSize()I
    .registers 2

    const/4 v0, 0x0

    .line 339
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getSerializedSize(Landroid/net/connectivity/com/google/protobuf/Schema;)I

    move-result p0

    return p0
.end method

.method getSerializedSize(Landroid/net/connectivity/com/google/protobuf/Schema;)I
    .registers 4

    .line 315
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 317
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Landroid/net/connectivity/com/google/protobuf/Schema;)I

    move-result p0

    if-ltz p0, :cond_d

    return p0

    .line 319
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "serialized size must be non-negative, was "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 325
    :cond_21
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_2f

    .line 326
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result p0

    return p0

    .line 330
    :cond_2f
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Landroid/net/connectivity/com/google/protobuf/Schema;)I

    move-result p1

    .line 331
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 135
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 136
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result p0

    return p0

    .line 139
    :cond_b
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->hashCodeIsNotMemoized()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 140
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->setMemoizedHashCode(I)V

    .line 143
    :cond_18
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result p0

    return p0
.end method

.method hashCodeIsNotMemoized()Z
    .registers 1

    .line 90
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public final isInitialized()Z
    .registers 2

    const/4 v0, 0x1

    .line 230
    invoke-static {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isInitialized(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;Z)Z

    move-result p0

    return p0
.end method

.method isMutable()Z
    .registers 2

    .line 70
    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v0, -0x80000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method protected makeImmutable()V
    .registers 2

    .line 209
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 210
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    return-void
.end method

.method markImmutable()V
    .registers 3

    .line 74
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    return-void
.end method

.method public final newBuilderForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3

    .line 108
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object p0
.end method

.method public bridge synthetic newBuilderForType()Landroid/net/connectivity/com/google/protobuf/MessageLite$Builder;
    .registers 1

    .line 43
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 113
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_MUTABLE_INSTANCE:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method setMemoizedHashCode(I)V
    .registers 2

    .line 82
    iput p1, p0, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method setMemoizedSerializedSize(I)V
    .registers 4

    if-ltz p1, :cond_f

    .line 301
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    const v1, 0x7fffffff

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    iput p1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    return-void

    .line 299
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "serialized size must be non-negative, was "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 130
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/google/protobuf/MessageLiteToString;->toString(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;)V
    .registers 3

    .line 307
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    .line 308
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    .line 309
    invoke-static {p1}, Landroid/net/connectivity/com/google/protobuf/CodedOutputStreamWriter;->forCodedOutput(Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;)Landroid/net/connectivity/com/google/protobuf/CodedOutputStreamWriter;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Landroid/net/connectivity/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Landroid/net/connectivity/com/google/protobuf/Writer;)V

    return-void
.end method
