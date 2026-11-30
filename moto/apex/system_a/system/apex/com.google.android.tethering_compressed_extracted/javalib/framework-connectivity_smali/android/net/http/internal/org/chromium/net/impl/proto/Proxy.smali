.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "Proxy.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

.field public static final blacklist HOST_FIELD_NUMBER:I = 0x2

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist PORT_FIELD_NUMBER:I = 0x3

.field public static final blacklist SCHEME_FIELD_NUMBER:I = 0x1


# instance fields
.field private blacklist bitField0_:I

.field private blacklist host_:Ljava/lang/String;

.field private blacklist port_:I

.field private blacklist scheme_:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$mclearHost(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->clearHost()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearPort(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->clearPort()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->clearScheme()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetHost(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->setHost(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetHostBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->setHostBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetPort(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->setPort(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 439
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;-><init>()V

    .line 442
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 443
    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 445
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    .line 23
    return-void
.end method

.method private blacklist clearHost()V
    .registers 2

    .line 102
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 103
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    .line 104
    return-void
.end method

.method private blacklist clearPort()V
    .registers 2

    .line 145
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 146
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->port_:I

    .line 147
    return-void
.end method

.method private blacklist clearScheme()V
    .registers 2

    .line 56
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->scheme_:I

    .line 58
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 1

    .line 448
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 1

    .line 226
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 229
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 165
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 172
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 152
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 159
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 177
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 184
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;"
        }
    .end annotation

    .line 454
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setHost(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 94
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 96
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    .line 97
    return-void
.end method

.method private blacklist setHostBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 111
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    .line 112
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 113
    return-void
.end method

.method private blacklist setPort(I)V
    .registers 3
    .param p1, "value"    # I

    .line 138
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 139
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->port_:I

    .line 140
    return-void
.end method

.method private blacklist setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 49
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->getNumber()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->scheme_:I

    .line 50
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    .line 51
    return-void
.end method


# virtual methods
.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 386
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_58

    .line 432
    throw v1

    .line 425
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 410
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 411
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;>;"
    if-nez v0, :cond_2e

    .line 412
    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    monitor-enter v1

    .line 413
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 414
    if-nez v0, :cond_29

    .line 415
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 418
    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 420
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 422
    :cond_2e
    :goto_2e
    return-object v0

    .line 407
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    return-object v0

    .line 394
    :pswitch_32
    const-string v0, "bitField0_"

    const-string v1, "scheme_"

    .line 397
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->internalGetVerifier()Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "host_"

    const-string v4, "port_"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 401
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1008\u0001\u0003\u1004\u0002"

    .line 404
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 391
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_4b
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy-IA;)V

    return-object v0

    .line 388
    :pswitch_51
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;-><init>()V

    return-object v0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4b
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist getHost()Ljava/lang/String;
    .registers 2

    .line 76
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getHostBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 85
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->host_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 2

    .line 131
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->port_:I

    return v0
.end method

.method public blacklist getScheme()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 3

    .line 41
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->scheme_:I

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->forNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    .line 42
    .local v0, "result":Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    if-nez v0, :cond_b

    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    goto :goto_c

    :cond_b
    move-object v1, v0

    :goto_c
    return-object v1
.end method

.method public blacklist hasHost()Z
    .registers 2

    .line 68
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasPort()Z
    .registers 2

    .line 123
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasScheme()Z
    .registers 3

    .line 33
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->bitField0_:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method
