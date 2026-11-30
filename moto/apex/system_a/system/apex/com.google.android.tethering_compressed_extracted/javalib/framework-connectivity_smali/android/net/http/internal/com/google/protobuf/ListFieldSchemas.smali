.class final Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;
.super Ljava/lang/Object;
.source "ListFieldSchemas.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# static fields
.field private static final blacklist FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

.field private static final blacklist LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 12
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->loadSchemaForFullRuntime()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    .line 13
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemaLite;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemaLite;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist full()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .registers 1

    .line 16
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    return-object v0
.end method

.method static blacklist lite()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .registers 1

    .line 20
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ListFieldSchemas;->LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;

    return-object v0
.end method

.method private static blacklist loadSchemaForFullRuntime()Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    .registers 4

    .line 24
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 25
    return-object v1

    .line 28
    :cond_6
    :try_start_6
    const-string v0, "com.google.protobuf.ListFieldSchemaFull"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 29
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ListFieldSchema;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1b} :catch_1c

    return-object v2

    .line 30
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_1c
    move-exception v0

    .line 31
    .local v0, "e":Ljava/lang/Exception;
    return-object v1
.end method
