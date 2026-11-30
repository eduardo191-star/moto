.class public final Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "Flags.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/FlagsOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;,
        Landroid/net/http/internal/org/chromium/net/httpflags/Flags$FlagsDefaultEntryHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/Flags;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagsOrBuilder;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

.field public static final blacklist FLAGS_FIELD_NUMBER:I = 0x1

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/Flags;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mgetMutableFlagsMap(Landroid/net/http/internal/org/chromium/net/httpflags/Flags;)Ljava/util/Map;
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->getMutableFlagsMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 425
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;-><init>()V

    .line 428
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    .line 429
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 431
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 35
    nop

    .line 37
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->emptyMapField()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 23
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 1

    .line 434
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method private blacklist getMutableFlagsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetMutableFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    return-object v0
.end method

.method private blacklist internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method private blacklist internalGetMutableFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_10

    .line 45
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mutableCopy()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 47
    :cond_10
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->flags_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;
    .registers 1

    .line 216
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/httpflags/Flags;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    .line 219
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 155
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 162
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 142
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 149
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 167
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/Flags;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 174
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/Flags;",
            ">;"
        }
    .end annotation

    .line 440
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist containsFlags(Ljava/lang/String;)Z
    .registers 4
    .param p1, "key"    # Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 66
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 376
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_50

    .line 418
    throw v1

    .line 411
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 396
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 397
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/Flags;>;"
    if-nez v0, :cond_2e

    .line 398
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    monitor-enter v1

    .line 399
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 400
    if-nez v0, :cond_29

    .line 401
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 404
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 406
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 408
    :cond_2e
    :goto_2e
    return-object v0

    .line 393
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/Flags;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    return-object v0

    .line 384
    :pswitch_32
    const-string v0, "flags_"

    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$FlagsDefaultEntryHolder;->defaultEntry:Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 388
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012"

    .line 390
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 381
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_43
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/httpflags/Flags-IA;)V

    return-object v0

    .line 378
    :pswitch_49
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;-><init>()V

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

.method public blacklist getFlags()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 74
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->getFlagsMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFlagsCount()I
    .registers 2

    .line 52
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getFlagsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .line 86
    nop

    .line 87
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    .line 86
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFlagsOrDefault(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 103
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 104
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 105
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 106
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    goto :goto_17

    :cond_16
    move-object v2, p2

    :goto_17
    return-object v2
.end method

.method public blacklist getFlagsOrThrow(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 120
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 121
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/Flags;->internalGetFlags()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 122
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 125
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v2

    .line 123
    :cond_16
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2
.end method
