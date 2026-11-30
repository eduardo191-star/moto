.class final Landroid/net/http/internal/com/google/protobuf/Protobuf;
.super Ljava/lang/Object;
.source "Protobuf.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# static fields
.field private static final blacklist INSTANCE:Landroid/net/http/internal/com/google/protobuf/Protobuf;

.field static blacklist assumeLiteRuntime:Z


# instance fields
.field private final blacklist schemaCache:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final blacklist schemaFactory:Landroid/net/http/internal/com/google/protobuf/SchemaFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->INSTANCE:Landroid/net/http/internal/com/google/protobuf/Protobuf;

    .line 30
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 123
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/ManifestSchemaFactory;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFactory:Landroid/net/http/internal/com/google/protobuf/SchemaFactory;

    .line 124
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;
    .registers 1

    .line 40
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->INSTANCE:Landroid/net/http/internal/com/google/protobuf/Protobuf;

    return-object v0
.end method


# virtual methods
.method blacklist getTotalSchemaSize()I
    .registers 5

    .line 127
    const/4 v0, 0x0

    .line 128
    .local v0, "result":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 129
    .local v2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    instance-of v3, v2, Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    if-eqz v3, :cond_23

    .line 130
    move-object v3, v2

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getSchemaSize()I

    move-result v3

    add-int/2addr v0, v3

    .line 132
    .end local v2    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    :cond_23
    goto :goto_b

    .line 133
    :cond_24
    return v0
.end method

.method blacklist isInitialized(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)Z"
        }
    .end annotation

    .line 66
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist makeImmutable(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)V"
        }
    .end annotation

    .line 61
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 62
    return-void
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;)V
    .registers 4
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 51
    return-void
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p2, "reader"    # Landroid/net/http/internal/com/google/protobuf/Reader;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Reader;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 57
    return-void
.end method

.method public blacklist registerSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/Schema;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;"
        }
    .end annotation

    .line 101
    .local p1, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    const-string v0, "messageType"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 102
    const-string v0, "schema"

    invoke-static {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 103
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Schema;

    return-object v0
.end method

.method public blacklist registerSchemaOverride(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/Schema;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;"
        }
    .end annotation

    .line 117
    .local p1, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    const-string v0, "messageType"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 118
    const-string v0, "schema"

    invoke-static {p2, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 119
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Schema;

    return-object v0
.end method

.method public blacklist schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;"
        }
    .end annotation

    .line 71
    .local p1, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const-string v0, "messageType"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 73
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 74
    .local v0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    if-nez v0, :cond_1c

    .line 75
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFactory:Landroid/net/http/internal/com/google/protobuf/SchemaFactory;

    invoke-interface {v1, p1}, Landroid/net/http/internal/com/google/protobuf/SchemaFactory;->createSchema(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 77
    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->registerSchema(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/Schema;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v1

    .line 78
    .local v1, "previous":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    if-eqz v1, :cond_1c

    .line 80
    move-object v0, v1

    .line 83
    .end local v1    # "previous":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    :cond_1c
    return-object v0
.end method

.method public blacklist schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;"
        }
    .end annotation

    .line 89
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    return-object v0
.end method

.method public blacklist writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 46
    return-void
.end method
