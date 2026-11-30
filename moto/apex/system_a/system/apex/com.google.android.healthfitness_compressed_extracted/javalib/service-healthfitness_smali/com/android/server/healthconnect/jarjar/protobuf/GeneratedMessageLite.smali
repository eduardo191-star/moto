.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.super Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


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
            "Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private memoizedSerializedSize:I

.field protected unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 9
    .line 10
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 13
    .line 14
    return-void
.end method

.method public static getDefaultInstance(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 8
    .line 9
    if-nez v0, :cond_28

    .line 10
    .line 11
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const/4 v2, 0x1

    .line 20
    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_16} :catch_1f

    .line 21
    .line 22
    .line 23
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    .line 24
    .line 25
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 30
    .line 31
    goto :goto_28

    .line 32
    :catch_1f
    move-exception p0

    .line 33
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 34
    .line 35
    const-string v1, "Class initialization cannot fail."

    .line 36
    .line 37
    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 38
    .line 39
    .line 40
    throw v0

    .line 41
    :cond_28
    :goto_28
    if-nez v0, :cond_46

    .line 42
    .line 43
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 50
    .line 51
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 56
    .line 57
    if-eqz v0, :cond_40

    .line 58
    .line 59
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    .line 60
    .line 61
    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    return-object v0

    .line 65
    :cond_40
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 66
    .line 67
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 68
    .line 69
    .line 70
    throw p0

    .line 71
    :cond_46
    return-object v0
.end method

.method public static varargs invokeOrDie(Ljava/lang/reflect/Method;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_20
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_4} :catch_5

    .line 5
    return-object p0

    .line 6
    :catch_5
    move-exception p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    instance-of p1, p0, Ljava/lang/RuntimeException;

    .line 12
    .line 13
    if-nez p1, :cond_1d

    .line 14
    .line 15
    instance-of p1, p0, Ljava/lang/Error;

    .line 16
    .line 17
    if-eqz p1, :cond_15

    .line 18
    .line 19
    check-cast p0, Ljava/lang/Error;

    .line 20
    .line 21
    throw p0

    .line 22
    :cond_15
    new-instance p1, Ljava/lang/RuntimeException;

    .line 23
    .line 24
    const-string p2, "Unexpected exception thrown by generated accessor method."

    .line 25
    .line 26
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    throw p1

    .line 30
    :cond_1d
    check-cast p0, Ljava/lang/RuntimeException;

    .line 31
    .line 32
    throw p0

    .line 33
    :catch_20
    move-exception p0

    .line 34
    new-instance p1, Ljava/lang/RuntimeException;

    .line 35
    .line 36
    const-string p2, "Couldn\'t use Java reflection to implement protocol message reflection."

    .line 37
    .line 38
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 39
    .line 40
    .line 41
    throw p1
.end method

.method public static final isInitialized(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Z)Z
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_MEMOIZED_IS_INITIALIZED:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Byte;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x1

    .line 14
    if-ne v0, v1, :cond_10

    .line 15
    .line 16
    return v1

    .line 17
    :cond_10
    if-nez v0, :cond_14

    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return p0

    .line 21
    :cond_14
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-interface {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz p1, :cond_2c

    .line 39
    .line 40
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->SET_MEMOIZED_IS_INITIALIZED:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    :cond_2c
    return v0
.end method

.method public static newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 7
    .line 8
    iput-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->info:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->objects:[Ljava/lang/Object;

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    const p2, 0xd800

    .line 18
    .line 19
    .line 20
    if-ge p0, p2, :cond_1b

    .line 21
    .line 22
    iput p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->flags:I

    .line 23
    .line 24
    :goto_17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    return-object v0

    .line 28
    :cond_1b
    and-int/lit16 p0, p0, 0x1fff

    .line 29
    .line 30
    const/16 v1, 0xd

    .line 31
    .line 32
    const/4 v2, 0x1

    .line 33
    :goto_20
    add-int/lit8 v3, v2, 0x1

    .line 34
    .line 35
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-lt v2, p2, :cond_30

    .line 40
    .line 41
    and-int/lit16 v2, v2, 0x1fff

    .line 42
    .line 43
    shl-int/2addr v2, v1

    .line 44
    or-int/2addr p0, v2

    .line 45
    add-int/lit8 v1, v1, 0xd

    .line 46
    .line 47
    move v2, v3

    .line 48
    goto :goto_20

    .line 49
    :cond_30
    shl-int p1, v2, v1

    .line 50
    .line 51
    or-int/2addr p0, p1

    .line 52
    iput p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->flags:I

    .line 53
    .line 54
    goto :goto_17
.end method

.method public static parseFrom(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;[B)Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 8

    .line 1
    array-length v4, p1

    .line 2
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    if-nez v4, :cond_8

    .line 7
    .line 8
    goto :goto_2b

    .line 9
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    :try_start_c
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    new-instance v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;

    .line 27
    .line 28
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    move-object v0, p0

    .line 36
    move-object v2, p1

    .line 37
    invoke-interface/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)V

    .line 38
    .line 39
    .line 40
    invoke-interface {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_2a
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_c .. :try_end_2a} :catch_4e
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException; {:try_start_c .. :try_end_2a} :catch_4b
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_2a} :catch_48
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_c .. :try_end_2a} :catch_51

    .line 41
    .line 42
    .line 43
    move-object p0, v1

    .line 44
    :goto_2b
    if-eqz p0, :cond_47

    .line 45
    .line 46
    const/4 p1, 0x1

    .line 47
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Z)Z

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    if-eqz p1, :cond_35

    .line 52
    .line 53
    goto :goto_47

    .line 54
    :cond_35
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;

    .line 55
    .line 56
    invoke-direct {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;-><init>()V

    .line 57
    .line 58
    .line 59
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-direct {v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 69
    .line 70
    .line 71
    throw v0

    .line 72
    :cond_47
    :goto_47
    return-object p0

    .line 73
    :catch_48
    move-exception v0

    .line 74
    move-object p0, v0

    .line 75
    goto :goto_59

    .line 76
    :catch_4b
    move-exception v0

    .line 77
    move-object p0, v0

    .line 78
    goto :goto_71

    .line 79
    :catch_4e
    move-exception v0

    .line 80
    move-object p0, v0

    .line 81
    goto :goto_7e

    .line 82
    :catch_51
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 87
    .line 88
    .line 89
    throw p0

    .line 90
    :goto_59
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    instance-of p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 95
    .line 96
    if-eqz p1, :cond_68

    .line 97
    .line 98
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 103
    .line 104
    throw p0

    .line 105
    :cond_68
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 106
    .line 107
    invoke-direct {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 111
    .line 112
    .line 113
    throw p1

    .line 114
    :goto_71
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 115
    .line 116
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-direct {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 124
    .line 125
    .line 126
    throw p1

    .line 127
    :goto_7e
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    .line 128
    .line 129
    .line 130
    move-result p1

    .line 131
    if-eqz p1, :cond_8a

    .line 132
    .line 133
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 134
    .line 135
    invoke-direct {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 136
    .line 137
    .line 138
    move-object p0, p1

    .line 139
    :cond_8a
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 140
    .line 141
    .line 142
    throw p0
.end method

.method public static registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->defaultInstanceMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 8
    .line 9
    return-object p0
.end method

.method public abstract dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    .line 1
    if-ne p0, p1, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_4
    if-nez p1, :cond_7

    .line 6
    .line 7
    goto :goto_11

    .line 8
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-eq v0, v1, :cond_13

    .line 17
    .line 18
    :goto_11
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    invoke-interface {v0, p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->equals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Z

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0
.end method

.method public final getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_35

    .line 6
    .line 7
    if-nez p1, :cond_1a

    .line 8
    .line 9
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    goto :goto_1e

    .line 27
    :cond_1a
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    :goto_1e
    if-ltz p0, :cond_21

    .line 32
    .line 33
    return p0

    .line 34
    :cond_21
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 35
    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v1, "serialized size must be non-negative, was "

    .line 39
    .line 40
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1

    .line 54
    :cond_35
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 55
    .line 56
    const v1, 0x7fffffff

    .line 57
    .line 58
    .line 59
    and-int v2, v0, v1

    .line 60
    .line 61
    if-eq v2, v1, :cond_41

    .line 62
    .line 63
    and-int p0, v0, v1

    .line 64
    .line 65
    return p0

    .line 66
    :cond_41
    if-nez p1, :cond_55

    .line 67
    .line 68
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 69
    .line 70
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-virtual {p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    goto :goto_59

    .line 86
    :cond_55
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    :goto_59
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    .line 91
    .line 92
    .line 93
    return p1
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_18

    .line 6
    .line 7
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-interface {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->hashCode(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0

    .line 25
    :cond_18
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 26
    .line 27
    if-nez v0, :cond_2f

    .line 28
    .line 29
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-interface {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->hashCode(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 47
    .line 48
    :cond_2f
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 49
    .line 50
    return p0
.end method

.method public final isMutable()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 2
    .line 3
    const/high16 v0, -0x80000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public final makeImmutable()V
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public final markImmutable()V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 2
    .line 3
    const v1, 0x7fffffff

    .line 4
    .line 5
    .line 6
    and-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 8
    .line 9
    return-void
.end method

.method public final newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_MUTABLE_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 8
    .line 9
    return-object p0
.end method

.method public final setMemoizedSerializedSize(I)V
    .registers 4

    .line 1
    if-ltz p1, :cond_f

    .line 2
    .line 3
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 4
    .line 5
    const/high16 v1, -0x80000000

    .line 6
    .line 7
    and-int/2addr v0, v1

    .line 8
    const v1, 0x7fffffff

    .line 9
    .line 10
    .line 11
    and-int/2addr p1, v1

    .line 12
    or-int/2addr p1, v0

    .line 13
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->memoizedSerializedSize:I

    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 17
    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string v1, "serialized size must be non-negative, was "

    .line 21
    .line 22
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLiteToString;->INDENT_BUFFER:[C

    .line 6
    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    const-string v2, "# "

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    invoke-static {p0, v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLiteToString;->reflectivePrintWithIndent(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Ljava/lang/StringBuilder;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;)V
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;

    .line 15
    .line 16
    if-eqz v1, :cond_12

    .line 17
    .line 18
    goto :goto_20

    .line 19
    :cond_12
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 25
    .line 26
    iput-object p1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 27
    .line 28
    iput-object v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 31
    .line 32
    .line 33
    :goto_20
    invoke-interface {v0, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method
