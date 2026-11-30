.class final Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;
.super Ljava/lang/Object;
.source "Protobuf.java"


# static fields
.field private static final INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;


# instance fields
.field private final schemaCache:Ljava/util/concurrent/ConcurrentMap;

.field private final schemaFactory:Lcom/android/server/art/jarjar/com/google/protobuf/SchemaFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    invoke-direct {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;-><init>()V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    .line 116
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ManifestSchemaFactory;

    invoke-direct {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ManifestSchemaFactory;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFactory:Lcom/android/server/art/jarjar/com/google/protobuf/SchemaFactory;

    return-void
.end method

.method public static getInstance()Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;
    .registers 1

    .line 33
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    return-object v0
.end method


# virtual methods
.method public registerSchema(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;
    .registers 4

    .line 94
    const-string v0, "messageType"

    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 95
    const-string v0, "schema"

    invoke-static {p2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 96
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    return-object p0
.end method

.method public schemaFor(Ljava/lang/Class;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;
    .registers 3

    .line 64
    const-string v0, "messageType"

    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 66
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaCache:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    if-nez v0, :cond_1c

    .line 68
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFactory:Lcom/android/server/art/jarjar/com/google/protobuf/SchemaFactory;

    invoke-interface {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaFactory;->createSchema(Ljava/lang/Class;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    .line 70
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->registerSchema(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    if-eqz p0, :cond_1c

    return-object p0

    :cond_1c
    return-object v0
.end method

.method public schemaFor(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;
    .registers 2

    .line 82
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object p0

    return-object p0
.end method
