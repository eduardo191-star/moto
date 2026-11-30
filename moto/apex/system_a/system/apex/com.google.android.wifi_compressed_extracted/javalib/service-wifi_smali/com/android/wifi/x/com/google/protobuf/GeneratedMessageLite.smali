.class public abstract Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.super Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;
.source "GeneratedMessageLite.java"


# static fields
.field private static final MEMOIZED_SERIALIZED_SIZE_MASK:I = 0x7fffffff

.field private static final MUTABLE_FLAG_MASK:I = -0x80000000

.field static final UNINITIALIZED_HASH_CODE:I = 0x0

.field static final UNINITIALIZED_SERIALIZED_SIZE:I = 0x7fffffff

.field private static defaultInstanceMap:Ljava/util/Map;


# instance fields
.field private memoizedSerializedSize:I

.field protected unknownFields:Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSetLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 357
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;-><init>()V

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 67
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/wifi/x/com/google/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private static checkMessageInitialized(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    if-eqz p0, :cond_16

    .line 1674
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 1676
    :cond_9
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->newUninitializedMessageException()Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException;

    move-result-object v0

    .line 1677
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    .line 1678
    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_16
    :goto_16
    return-object p0
.end method

.method private computeSerializedSize(Lcom/android/wifi/x/com/google/protobuf/Schema;)I
    .registers 2

    if-nez p1, :cond_f

    .line 345
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 348
    :cond_f
    invoke-interface {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected static emptyDoubleList()Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;
    .registers 1

    .line 1535
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->emptyList()Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static emptyIntList()Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;
    .registers 1

    .line 1508
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->emptyList()Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    move-result-object v0

    return-object v0
.end method

.method protected static emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1553
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/ProtobufArrayList;->emptyList()Lcom/android/wifi/x/com/google/protobuf/ProtobufArrayList;

    move-result-object v0

    return-object v0
.end method

.method static getDefaultInstance(Ljava/lang/Class;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 4

    .line 362
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    if-nez v0, :cond_28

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
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    goto :goto_28

    :catch_1f
    move-exception p0

    .line 369
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Class initialization cannot fail."

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_28
    :goto_28
    if-nez v0, :cond_42

    .line 376
    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/UnsafeUtil;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 381
    sget-object v1, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 379
    :cond_3c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_42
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

.method private static final isInitialized(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Z)Z
    .registers 5

    .line 1489
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_MEMOIZED_IS_INITIALIZED:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    .line 1490
    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v0

    if-eqz p1, :cond_2d

    .line 1500
    sget-object p1, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->SET_MEMOIZED_IS_INITIALIZED:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    if-eqz v0, :cond_29

    move-object v2, p0

    goto :goto_2a

    :cond_29
    move-object v2, v1

    .line 1501
    :goto_2a
    invoke-virtual {p0, p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    return v0
.end method

.method protected static mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;)Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;
    .registers 2

    .line 1512
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    .line 1513
    invoke-interface {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;->mutableCopyWithCapacity(I)Lcom/android/wifi/x/com/google/protobuf/Internal$IntList;

    move-result-object p0

    return-object p0
.end method

.method protected static mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;
    .registers 2

    .line 1557
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    .line 1558
    invoke-interface {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    return-object p0
.end method

.method protected static newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 399
    new-instance v0, Lcom/android/wifi/x/com/google/protobuf/RawMessageInfo;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/RawMessageInfo;-><init>(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method protected static parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 1748
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    move-result-object p1

    .line 1749
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    .line 1746
    invoke-static {p0, p1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 1745
    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method protected static parseFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 5

    .line 1729
    array-length v0, p1

    .line 1731
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    const/4 v2, 0x0

    .line 1730
    invoke-static {p0, p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[BIILcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 1729
    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->checkMessageInitialized(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method static parsePartialFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 4

    .line 1598
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 1602
    :try_start_4
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    .line 1603
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->forCodedInput(Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;)Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;

    move-result-object p1

    invoke-interface {v0, p0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    .line 1604
    invoke-interface {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_16
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_4 .. :try_end_16} :catch_1b
    .catch Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException; {:try_start_4 .. :try_end_16} :catch_19
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_16} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_16} :catch_1d

    return-object p0

    :catch_17
    move-exception p1

    goto :goto_2e

    :catch_19
    move-exception p1

    goto :goto_47

    :catch_1b
    move-exception p1

    goto :goto_50

    :catch_1d
    move-exception p0

    .line 1618
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz p1, :cond_2d

    .line 1619
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    throw p0

    .line 1621
    :cond_2d
    throw p0

    .line 1613
    :goto_2e
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    instance-of p2, p2, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz p2, :cond_3d

    .line 1614
    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    throw p0

    .line 1616
    :cond_3d
    new-instance p2, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p2, p1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {p2, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1611
    :goto_47
    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1606
    :goto_50
    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result p2

    if-eqz p2, :cond_5c

    .line 1607
    new-instance p2, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p2, p1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object p1, p2

    .line 1609
    :cond_5c
    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static parsePartialFrom(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;[BIILcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 11

    if-nez p3, :cond_3

    return-object p0

    .line 1637
    :cond_3
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    .line 1639
    :try_start_7
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    add-int v4, p2, p3

    .line 1640
    new-instance v5, Lcom/android/wifi/x/com/google/protobuf/ArrayDecoders$Registers;

    invoke-direct {v5, p4}, Lcom/android/wifi/x/com/google/protobuf/ArrayDecoders$Registers;-><init>(Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    move-object v2, p1

    move v3, p2

    invoke-interface/range {v0 .. v5}, Lcom/android/wifi/x/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILcom/android/wifi/x/com/google/protobuf/ArrayDecoders$Registers;)V

    .line 1642
    invoke-interface {v0, v1}, Lcom/android/wifi/x/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_1e
    .catch Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException; {:try_start_7 .. :try_end_1e} :catch_25
    .catch Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException; {:try_start_7 .. :try_end_1e} :catch_22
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
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1651
    :goto_31
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    if-eqz p1, :cond_40

    .line 1652
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    throw p0

    .line 1654
    :cond_40
    new-instance p1, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {p1, v1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1649
    :goto_4a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1644
    :goto_53
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result p1

    if-eqz p1, :cond_5f

    .line 1645
    new-instance p1, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object p0, p1

    .line 1647
    :cond_5f
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/wifi/x/com/google/protobuf/MessageLite;)Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method protected static registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V
    .registers 3

    .line 393
    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 394
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method buildMessageInfo()Ljava/lang/Object;
    .registers 3

    .line 354
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->BUILD_MESSAGE_INFO:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method clearMemoizedHashCode()V
    .registers 2

    const/4 v0, 0x0

    .line 86
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method clearMemoizedSerializedSize()V
    .registers 2

    const v0, 0x7fffffff

    .line 288
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    return-void
.end method

.method computeHashCode()I
    .registers 2

    .line 147
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected final createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3

    .line 218
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object p0
.end method

.method protected abstract dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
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
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    check-cast p1, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    invoke-interface {v0, p0, p1}, Lcom/android/wifi/x/com/google/protobuf/Schema;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getDefaultInstanceForType()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 102
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_DEFAULT_INSTANCE:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/android/wifi/x/com/google/protobuf/MessageLite;
    .registers 1

    .line 43
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method getMemoizedHashCode()I
    .registers 1

    .line 78
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return p0
.end method

.method getMemoizedSerializedSize()I
    .registers 2

    .line 293
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v0, 0x7fffffff

    and-int/2addr p0, v0

    return p0
.end method

.method public getSerializedSize()I
    .registers 2

    const/4 v0, 0x0

    .line 339
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/wifi/x/com/google/protobuf/Schema;)I

    move-result p0

    return p0
.end method

.method getSerializedSize(Lcom/android/wifi/x/com/google/protobuf/Schema;)I
    .registers 4

    .line 315
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 317
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Lcom/android/wifi/x/com/google/protobuf/Schema;)I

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
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_2f

    .line 326
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getMemoizedSerializedSize()I

    move-result p0

    return p0

    .line 330
    :cond_2f
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->computeSerializedSize(Lcom/android/wifi/x/com/google/protobuf/Schema;)I

    move-result p1

    .line 331
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 135
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 136
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result p0

    return p0

    .line 139
    :cond_b
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->hashCodeIsNotMemoized()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 140
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->setMemoizedHashCode(I)V

    .line 143
    :cond_18
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result p0

    return p0
.end method

.method hashCodeIsNotMemoized()Z
    .registers 1

    .line 90
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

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
    invoke-static {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;Z)Z

    move-result p0

    return p0
.end method

.method isMutable()Z
    .registers 2

    .line 70
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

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
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 210
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->markImmutable()V

    return-void
.end method

.method markImmutable()V
    .registers 3

    .line 74
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    return-void
.end method

.method public final newBuilderForType()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3

    .line 108
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    return-object p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/android/wifi/x/com/google/protobuf/MessageLite$Builder;
    .registers 1

    .line 43
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method newMutableInstance()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 113
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_MUTABLE_INSTANCE:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method setMemoizedHashCode(I)V
    .registers 2

    .line 82
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method setMemoizedSerializedSize(I)V
    .registers 4

    if-ltz p1, :cond_f

    .line 301
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    const v1, 0x7fffffff

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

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

    invoke-static {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/MessageLiteToString;->toString(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/CodedOutputStream;)V
    .registers 3

    .line 307
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->getInstance()Lcom/android/wifi/x/com/google/protobuf/Protobuf;

    move-result-object v0

    .line 308
    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/wifi/x/com/google/protobuf/Schema;

    move-result-object v0

    .line 309
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedOutputStreamWriter;->forCodedOutput(Lcom/android/wifi/x/com/google/protobuf/CodedOutputStream;)Lcom/android/wifi/x/com/google/protobuf/CodedOutputStreamWriter;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lcom/android/wifi/x/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Writer;)V

    return-void
.end method
