.class public final Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "FlagValue.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/FlagValueOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;,
        Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;,
        Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValueOrBuilder;"
    }
.end annotation


# static fields
.field public static final blacklist CONSTRAINED_VALUES_FIELD_NUMBER:I = 0x8

.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$maddAllConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;Ljava/lang/Iterable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->addAllConstrainedValues(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->addConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->addConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->clearConstrainedValues()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mremoveConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->removeConstrainedValues(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->setConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 2105
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;-><init>()V

    .line 2108
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 2109
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 2111
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 23
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->emptyProtobufList()Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 24
    return-void
.end method

.method private blacklist addAllConstrainedValues(Ljava/lang/Iterable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;)V"
        }
    .end annotation

    .line 1743
    .local p1, "values":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->ensureConstrainedValuesIsMutable()V

    .line 1744
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 1746
    return-void
.end method

.method private blacklist addConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1728
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1729
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->ensureConstrainedValuesIsMutable()V

    .line 1730
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(ILjava/lang/Object;)V

    .line 1731
    return-void
.end method

.method private blacklist addConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1712
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1713
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->ensureConstrainedValuesIsMutable()V

    .line 1714
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 1715
    return-void
.end method

.method private blacklist clearConstrainedValues()V
    .registers 2

    .line 1757
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->emptyProtobufList()Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 1758
    return-void
.end method

.method private blacklist ensureConstrainedValuesIsMutable()V
    .registers 3

    .line 1678
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 1679
    .local v0, "tmp":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;>;"
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_f

    .line 1680
    nop

    .line 1681
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    .line 1683
    :cond_f
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 1

    .line 2114
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 1

    .line 1850
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 1853
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1826
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1833
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1789
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1796
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1838
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1845
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1813
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1820
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1776
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1783
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1801
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1808
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
            ">;"
        }
    .end annotation

    .line 2120
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist removeConstrainedValues(I)V
    .registers 3
    .param p1, "index"    # I

    .line 1769
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->ensureConstrainedValuesIsMutable()V

    .line 1770
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->remove(I)Ljava/lang/Object;

    .line 1771
    return-void
.end method

.method private blacklist setConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1697
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1698
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->ensureConstrainedValuesIsMutable()V

    .line 1699
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1700
    return-void
.end method


# virtual methods
.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 2056
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_50

    .line 2098
    throw v1

    .line 2091
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 2076
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 2077
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;>;"
    if-nez v0, :cond_2e

    .line 2078
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    monitor-enter v1

    .line 2079
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 2080
    if-nez v0, :cond_29

    .line 2081
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 2084
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 2086
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 2088
    :cond_2e
    :goto_2e
    return-object v0

    .line 2073
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    return-object v0

    .line 2064
    :pswitch_32
    const-string v0, "constrainedValues_"

    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 2068
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0001\u0000\u0000\u0008\u0008\u0001\u0000\u0001\u0000\u0008\u001b"

    .line 2070
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 2061
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_43
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue-IA;)V

    return-object v0

    .line 2058
    :pswitch_49
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;-><init>()V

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

.method public blacklist getConstrainedValues(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p1, "index"    # I

    .line 1662
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    return-object v0
.end method

.method public blacklist getConstrainedValuesCount()I
    .registers 2

    .line 1649
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getConstrainedValuesList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;"
        }
    .end annotation

    .line 1623
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    return-object v0
.end method

.method public blacklist getConstrainedValuesOrBuilder(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;
    .registers 3
    .param p1, "index"    # I

    .line 1675
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;

    return-object v0
.end method

.method public blacklist getConstrainedValuesOrBuilderList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;",
            ">;"
        }
    .end annotation

    .line 1636
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->constrainedValues_:Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;

    return-object v0
.end method
