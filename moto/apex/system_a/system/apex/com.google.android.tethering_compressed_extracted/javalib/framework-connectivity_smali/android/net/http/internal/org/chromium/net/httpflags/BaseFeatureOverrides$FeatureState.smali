.class public final Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "BaseFeatureOverrides.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStateOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FeatureState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;,
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$ParamsDefaultEntryHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStateOrBuilder;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

.field public static final blacklist ENABLED_FIELD_NUMBER:I = 0x1

.field public static final blacklist PARAMS_FIELD_NUMBER:I = 0x2

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist bitField0_:I

.field private blacklist enabled_:Z

.field private blacklist params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mclearEnabled(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->clearEnabled()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetMutableParamsMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)Ljava/util/Map;
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->getMutableParamsMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetEnabled(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->setEnabled(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1145
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;-><init>()V

    .line 1148
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    .line 1149
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1151
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 268
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 340
    nop

    .line 342
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->emptyMapField()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 269
    return-void
.end method

.method private blacklist clearEnabled()V
    .registers 2

    .line 325
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->bitField0_:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->bitField0_:I

    .line 326
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->enabled_:Z

    .line 327
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 1

    .line 1154
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method private blacklist getMutableParamsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 586
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetMutableParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    return-object v0
.end method

.method private blacklist internalGetMutableParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 349
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_10

    .line 350
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mutableCopy()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 352
    :cond_10
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method private blacklist internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 345
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->params_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;
    .registers 1

    .line 666
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    .line 669
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 642
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 649
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 605
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 612
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 654
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 661
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 629
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 636
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 592
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 599
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 617
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 624
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1160
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setEnabled(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 312
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->bitField0_:I

    .line 313
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->enabled_:Z

    .line 314
    return-void
.end method


# virtual methods
.method public blacklist containsParams(Ljava/lang/String;)Z
    .registers 4
    .param p1, "key"    # Ljava/lang/String;

    .line 399
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 400
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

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

    .line 1093
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_54

    .line 1138
    throw v1

    .line 1131
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1116
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1117
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    if-nez v0, :cond_2e

    .line 1118
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    monitor-enter v1

    .line 1119
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 1120
    if-nez v0, :cond_29

    .line 1121
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 1124
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1126
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 1128
    :cond_2e
    :goto_2e
    return-object v0

    .line 1113
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v0

    .line 1101
    :pswitch_32
    const-string v0, "bitField0_"

    const-string v1, "enabled_"

    const-string v2, "params_"

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$ParamsDefaultEntryHolder;->defaultEntry:Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 1107
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0001\u0000\u0000\u0001\u1007\u0000\u00022"

    .line 1110
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 1098
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_47
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides-IA;)V

    return-object v0

    .line 1095
    :pswitch_4d
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;-><init>()V

    return-object v0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist getEnabled()Z
    .registers 2

    .line 299
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->enabled_:Z

    return v0
.end method

.method public blacklist getParams()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 408
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->getParamsMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getParamsCount()I
    .registers 2

    .line 357
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getParamsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 449
    nop

    .line 450
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    .line 449
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getParamsOrDefault(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 495
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 496
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 497
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 498
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    goto :goto_17

    :cond_16
    move-object v2, p2

    :goto_17
    return-object v2
.end method

.method public blacklist getParamsOrThrow(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 540
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 541
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 542
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->internalGetParams()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 543
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 546
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v2

    .line 544
    :cond_16
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2
.end method

.method public blacklist hasEnabled()Z
    .registers 3

    .line 285
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->bitField0_:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method
