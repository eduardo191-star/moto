.class public Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
.super Ljava/lang/Object;
.source "ExtensionRegistryLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;,
        Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ExtensionClassHolder;
    }
.end annotation


# static fields
.field static final blacklist EMPTY_REGISTRY_LITE:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

.field static final blacklist EXTENSION_CLASS_NAME:Ljava/lang/String; = "com.google.protobuf.Extension"

.field private static volatile blacklist eagerlyParseMessageSets:Z

.field private static volatile blacklist emptyRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;


# instance fields
.field private final blacklist extensionsByNumber:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 54
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->eagerlyParseMessageSets:Z

    .line 168
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;-><init>(Z)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    .line 166
    return-void
.end method

.method constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 3
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    if-ne p1, v0, :cond_e

    .line 172
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    goto :goto_16

    .line 174
    :cond_e
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    .line 176
    :goto_16
    return-void
.end method

.method constructor blacklist <init>(Z)V
    .registers 3
    .param p1, "empty"    # Z

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    .line 183
    return-void
.end method

.method public static blacklist getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .registers 3

    .line 99
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-eqz v0, :cond_7

    .line 100
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->EMPTY_REGISTRY_LITE:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    return-object v0

    .line 102
    :cond_7
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->emptyRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 103
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    if-nez v0, :cond_1f

    .line 104
    const-class v1, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    monitor-enter v1

    .line 105
    :try_start_e
    sget-object v2, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->emptyRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-object v0, v2

    .line 106
    if-nez v0, :cond_1a

    .line 107
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryFactory;->createEmpty()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v2

    move-object v0, v2

    sput-object v2, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->emptyRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 109
    :cond_1a
    monitor-exit v1

    goto :goto_1f

    :catchall_1c
    move-exception v2

    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_1c

    throw v2

    .line 111
    :cond_1f
    :goto_1f
    return-object v0
.end method

.method public static blacklist isEagerlyParseMessageSets()Z
    .registers 1

    .line 73
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->eagerlyParseMessageSets:Z

    return v0
.end method

.method public static blacklist newInstance()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .registers 1

    .line 87
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-eqz v0, :cond_a

    .line 88
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;-><init>()V

    goto :goto_e

    .line 89
    :cond_a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryFactory;->create()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    .line 87
    :goto_e
    return-object v0
.end method

.method public static blacklist setEagerlyParseMessageSets(Z)V
    .registers 1
    .param p0, "isEagerlyParse"    # Z

    .line 77
    sput-boolean p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->eagerlyParseMessageSets:Z

    .line 78
    return-void
.end method


# virtual methods
.method public final blacklist add(Landroid/net/http/internal/com/google/protobuf/ExtensionLite;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<",
            "**>;)V"
        }
    .end annotation

    .line 144
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/ExtensionLite;, "Landroid/net/http/internal/com/google/protobuf/ExtensionLite<**>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    if-eqz v0, :cond_a

    .line 145
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->add(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V

    .line 147
    :cond_a
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-nez v0, :cond_3f

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryFactory;->isFullRegistry(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 149
    :try_start_14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "add"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ExtensionClassHolder;->INSTANCE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_2d} :catch_2e

    .line 153
    goto :goto_3f

    .line 150
    :catch_2e
    move-exception v0

    .line 151
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    .line 152
    const-string v3, "Could not invoke ExtensionRegistry#add for %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 155
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3f
    :goto_3f
    return-void
.end method

.method public final blacklist add(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;)V"
        }
    .end annotation

    .line 134
    .local p1, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    new-instance v1, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;

    .line 135
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getContainingTypeDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getNumber()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;-><init>(Ljava/lang/Object;I)V

    .line 134
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    return-void
.end method

.method public blacklist findLiteExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;
    .registers 5
    .param p2, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ContainingType::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(TContainingType;I)",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "TContainingType;*>;"
        }
    .end annotation

    .line 128
    .local p1, "containingTypeDefaultInstance":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TContainingType;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->extensionsByNumber:Ljava/util/Map;

    new-instance v1, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;

    invoke-direct {v1, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite$ObjectIntPair;-><init>(Ljava/lang/Object;I)V

    .line 129
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    .line 128
    return-object v0
.end method

.method public blacklist getUnmodifiable()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .registers 2

    .line 116
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;-><init>(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    return-object v0
.end method
