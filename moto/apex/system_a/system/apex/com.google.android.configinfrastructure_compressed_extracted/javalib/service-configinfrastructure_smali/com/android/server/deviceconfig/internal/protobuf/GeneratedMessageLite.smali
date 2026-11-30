.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.super Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$GeneratedExtension;,
        Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;,
        Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;,
        Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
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
            "Ljava/lang/Object;",
            "Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private memoizedSerializedSize:I

.field protected unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 363
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 37
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;-><init>()V

    const/4 v0, -0x1

    .line 55
    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 61
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private static checkMessageInitialized(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 2

    if-eqz p0, :cond_16

    .line 1691
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 1693
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;->newUninitializedMessageException()Lcom/android/server/deviceconfig/internal/protobuf/UninitializedMessageException;

    move-result-object v0

    .line 1694
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    .line 1695
    invoke-virtual {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_16
    :goto_16
    return-object p0
.end method

.method protected static emptyProtobufList()Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1574
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ProtobufArrayList;->emptyList()Lcom/android/server/deviceconfig/internal/protobuf/ProtobufArrayList;

    move-result-object v0

    return-object v0
.end method

.method static getDefaultInstance(Ljava/lang/Class;)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 4

    .line 368
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    if-nez v0, :cond_28

    .line 373
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_16} :catch_1f

    .line 377
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    goto :goto_28

    :catch_1f
    move-exception p0

    .line 375
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Class initialization cannot fail."

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_28
    :goto_28
    if-nez v0, :cond_42

    .line 382
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 387
    sget-object v1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 385
    :cond_3c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_42
    return-object v0
.end method

.method static varargs invokeOrDie(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1254
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_20
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 1259
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 1260
    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-nez p1, :cond_1d

    .line 1262
    instance-of p1, p0, Ljava/lang/Error;

    if-eqz p1, :cond_15

    .line 1263
    check-cast p0, Ljava/lang/Error;

    throw p0

    .line 1265
    :cond_15
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unexpected exception thrown by generated accessor method."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1261
    :cond_1d
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    :catch_20
    move-exception p0

    .line 1256
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Couldn\'t use Java reflection to implement protocol message reflection."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method protected static final isInitialized(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;Z)Z
    .registers 4

    .line 1505
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_MEMOIZED_IS_INITIALIZED:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 1506
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    return v1

    :cond_10
    if-nez v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 1513
    :cond_14
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v0

    if-eqz p1, :cond_2c

    .line 1516
    sget-object p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->SET_MEMOIZED_IS_INITIALIZED:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    if-eqz v0, :cond_28

    move-object v1, p0

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    .line 1517
    :goto_29
    invoke-virtual {p0, p1, v1}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2c
    return v0
.end method

.method protected static newMessageInfo(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 405
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/RawMessageInfo;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method protected static parseFrom(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;[B)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 5

    .line 1746
    array-length v0, p1

    .line 1747
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    move-result-object v1

    const/4 v2, 0x0

    .line 1746
    invoke-static {p0, p1, v2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;[BIILcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->checkMessageInitialized(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method private static parsePartialFrom(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;[BIILcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;)Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 11

    .line 1654
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object v1

    .line 1656
    :try_start_4
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    add-int v4, p2, p3

    .line 1657
    new-instance v5, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;

    invoke-direct {v5, p4}, Lcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;)V

    move-object v2, p1

    move v3, p2

    invoke-interface/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILcom/android/server/deviceconfig/internal/protobuf/ArrayDecoders$Registers;)V

    .line 1659
    invoke-interface {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_1b
    .catch Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException; {:try_start_4 .. :try_end_1b} :catch_22
    .catch Lcom/android/server/deviceconfig/internal/protobuf/UninitializedMessageException; {:try_start_4 .. :try_end_1b} :catch_1f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_1b} :catch_1c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_1b} :catch_25

    return-object v1

    :catch_1c
    move-exception v0

    move-object p0, v0

    goto :goto_2e

    :catch_1f
    move-exception v0

    move-object p0, v0

    goto :goto_47

    :catch_22
    move-exception v0

    move-object p0, v0

    goto :goto_50

    .line 1673
    :catch_25
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1668
    :goto_2e
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    if-eqz p1, :cond_3d

    .line 1669
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    throw p0

    .line 1671
    :cond_3d
    new-instance p1, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    invoke-virtual {p1, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1666
    :goto_47
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1661
    :goto_50
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 1662
    new-instance p1, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    move-object p0, p1

    .line 1664
    :cond_5c
    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method protected static registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V
    .registers 3

    .line 399
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 400
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method buildMessageInfo()Ljava/lang/Object;
    .registers 2

    .line 360
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->BUILD_MESSAGE_INFO:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method clearMemoizedHashCode()V
    .registers 2

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method clearMemoizedSerializedSize()V
    .registers 2

    const v0, 0x7fffffff

    .line 294
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    return-void
.end method

.method computeHashCode()I
    .registers 2

    .line 141
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 290
    invoke-virtual {p0, p1, v0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    .line 285
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected abstract dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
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

    .line 156
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_13

    return v0

    .line 160
    :cond_13
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-interface {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 2

    .line 96
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;
    .registers 1

    .line 37
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method getMemoizedHashCode()I
    .registers 1

    .line 72
    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 129
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 130
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result p0

    return p0

    .line 133
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->hashCodeIsNotMemoized()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 134
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->computeHashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->setMemoizedHashCode(I)V

    .line 137
    :cond_18
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

    move-result p0

    return p0
.end method

.method hashCodeIsNotMemoized()Z
    .registers 1

    .line 84
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->getMemoizedHashCode()I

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

    .line 223
    invoke-static {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;Z)Z

    move-result p0

    return p0
.end method

.method isMutable()Z
    .registers 2

    .line 64
    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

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

    .line 203
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->getInstance()Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 204
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->markImmutable()V

    return-void
.end method

.method markImmutable()V
    .registers 3

    .line 68
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    return-void
.end method

.method public final newBuilderForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 102
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;

    return-object p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite$Builder;
    .registers 1

    .line 37
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 2

    .line 106
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_MUTABLE_INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method setMemoizedHashCode(I)V
    .registers 2

    .line 76
    iput p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method setMemoizedSerializedSize(I)V
    .registers 4

    if-ltz p1, :cond_f

    .line 307
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    const v1, 0x7fffffff

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    return-void

    .line 305
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "serialized size must be non-negative, was "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 123
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteToString;->toString(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
