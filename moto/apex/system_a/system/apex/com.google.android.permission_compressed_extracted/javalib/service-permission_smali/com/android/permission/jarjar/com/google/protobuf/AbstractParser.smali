.class public abstract Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;
.super Ljava/lang/Object;
.source "AbstractParser.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/Parser;


# static fields
.field private static final EMPTY_REGISTRY:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private checkMessageInitialized(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 3

    if-eqz p1, :cond_16

    .line 43
    invoke-interface {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 44
    :cond_9
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->newUninitializedMessageException(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_16
    :goto_16
    return-object p1
.end method

.method private newUninitializedMessageException(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 29
    instance-of p0, p1, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    if-eqz p0, :cond_b

    .line 30
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;->newUninitializedMessageException()Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;

    move-result-object p0

    return-object p0

    .line 32
    :cond_b
    new-instance p0, Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    return-object p0
.end method


# virtual methods
.method public parseFrom([B)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 3

    .line 185
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->parseFrom([BLcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public parseFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 5

    .line 168
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->checkMessageInitialized(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public parseFrom([BLcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 5

    const/4 v0, 0x0

    .line 180
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->parseFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic parseFrom([B)Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;->parseFrom([B)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public abstract parsePartialFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
.end method
