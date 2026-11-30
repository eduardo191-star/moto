.class public final Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "BaseFeatureOverrides.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverridesOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;,
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;,
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStatesDefaultEntryHolder;,
        Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStateOrBuilder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverridesOrBuilder;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

.field public static final blacklist FEATURE_STATES_FIELD_NUMBER:I = 0x1

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mgetMutableFeatureStatesMap(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Ljava/util/Map;
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getMutableFeatureStatesMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1564
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;-><init>()V

    .line 1567
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    .line 1568
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1570
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1175
    nop

    .line 1177
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->emptyMapField()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 22
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 1

    .line 1573
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method private blacklist getMutableFeatureStatesMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1276
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetMutableFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    return-object v0
.end method

.method private blacklist internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1180
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method private blacklist internalGetMutableFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1184
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_10

    .line 1185
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mutableCopy()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 1187
    :cond_10
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->featureStates_:Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 1

    .line 1356
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    .line 1359
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1332
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1339
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1295
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1302
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1344
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1351
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1319
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1326
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1282
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1289
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1307
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1314
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;",
            ">;"
        }
    .end annotation

    .line 1579
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist containsFeatureStates(Ljava/lang/String;)Z
    .registers 4
    .param p1, "key"    # Ljava/lang/String;

    .line 1205
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1206
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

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

    .line 1515
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_50

    .line 1557
    throw v1

    .line 1550
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1535
    :pswitch_13
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1536
    .local v0, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;>;"
    if-nez v0, :cond_2e

    .line 1537
    const-class v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    monitor-enter v1

    .line 1538
    :try_start_1a
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v0, v2

    .line 1539
    if-nez v0, :cond_29

    .line 1540
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v0, v2

    .line 1543
    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1545
    :cond_29
    monitor-exit v1

    goto :goto_2e

    :catchall_2b
    move-exception v2

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v2

    .line 1547
    :cond_2e
    :goto_2e
    return-object v0

    .line 1532
    .end local v0    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    return-object v0

    .line 1523
    :pswitch_32
    const-string v0, "featureStates_"

    sget-object v1, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStatesDefaultEntryHolder;->defaultEntry:Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 1527
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012"

    .line 1529
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 1520
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_43
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides-IA;)V

    return-object v0

    .line 1517
    :pswitch_49
    new-instance v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;-><init>()V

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

.method public blacklist getFeatureStates()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1214
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->getFeatureStatesMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFeatureStatesCount()I
    .registers 2

    .line 1192
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getFeatureStatesMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation

    .line 1226
    nop

    .line 1227
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    .line 1226
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFeatureStatesOrDefault(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    .line 1243
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1244
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 1245
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 1246
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    goto :goto_17

    :cond_16
    move-object v2, p2

    :goto_17
    return-object v2
.end method

.method public blacklist getFeatureStatesOrThrow(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 1259
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1260
    .local v0, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    .line 1261
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->internalGetFeatureStates()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v1

    .line 1262
    .local v1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1265
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    return-object v2

    .line 1263
    :cond_16
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2
.end method
