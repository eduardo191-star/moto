.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "ProxyOptions.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptionsOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptionsOrBuilder;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist PROXIES_FIELD_NUMBER:I = 0x1


# instance fields
.field private blacklist proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$maddAllProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;Ljava/lang/Iterable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->addAllProxies(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->addProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->addProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->clearProxies()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mremoveProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->removeProxies(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->setProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 380
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;-><init>()V

    .line 383
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 384
    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 386
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->emptyProtobufList()Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 23
    return-void
.end method

.method private blacklist addAllProxies(Ljava/lang/Iterable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;)V"
        }
    .end annotation

    .line 103
    .local p1, "values":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->ensureProxiesIsMutable()V

    .line 104
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 106
    return-void
.end method

.method private blacklist addProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 94
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->ensureProxiesIsMutable()V

    .line 96
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(ILjava/lang/Object;)V

    .line 97
    return-void
.end method

.method private blacklist addProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 84
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->ensureProxiesIsMutable()V

    .line 86
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 87
    return-void
.end method

.method private blacklist clearProxies()V
    .registers 2

    .line 111
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->emptyProtobufList()Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 112
    return-void
.end method

.method private blacklist ensureProxiesIsMutable()V
    .registers 3

    .line 62
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 63
    .local v0, "tmp":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;>;"
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_f

    .line 64
    nop

    .line 65
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 67
    :cond_f
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 1

    .line 389
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 1

    .line 198
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 201
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 137
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 144
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 124
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 131
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 149
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 156
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;",
            ">;"
        }
    .end annotation

    .line 395
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist removeProxies(I)V
    .registers 3
    .param p1, "index"    # I

    .line 117
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->ensureProxiesIsMutable()V

    .line 118
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->remove(I)Ljava/lang/Object;

    .line 119
    return-void
.end method

.method private blacklist setProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 75
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->ensureProxiesIsMutable()V

    .line 77
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 78
    return-void
.end method


# virtual methods
.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 331
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_50

    .line 373
    throw v1

    .line 366
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 351
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 352
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;>;"
    if-nez v0, :cond_2e

    .line 353
    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    monitor-enter v1

    .line 354
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 355
    if-nez v0, :cond_29

    .line 356
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 359
    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 361
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 363
    :cond_2e
    :goto_2e
    return-object v0

    .line 348
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v0

    .line 339
    :pswitch_32
    const-string v0, "proxies_"

    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 343
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 345
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 336
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_43
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions-IA;)V

    return-object v0

    .line 333
    :pswitch_49
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;-><init>()V

    return-object v0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist getProxies(I)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p1, "index"    # I

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public blacklist getProxiesCount()I
    .registers 2

    .line 45
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getProxiesList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    return-object v0
.end method

.method public blacklist getProxiesOrBuilder(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;
    .registers 3
    .param p1, "index"    # I

    .line 59
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;

    return-object v0
.end method

.method public blacklist getProxiesOrBuilderList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->proxies_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    return-object v0
.end method
