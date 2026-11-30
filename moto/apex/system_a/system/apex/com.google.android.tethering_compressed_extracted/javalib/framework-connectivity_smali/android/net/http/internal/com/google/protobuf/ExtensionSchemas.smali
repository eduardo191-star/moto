.class final Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;
.super Ljava/lang/Object;
.source "ExtensionSchemas.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# static fields
.field private static final blacklist FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation
.end field

.field private static final blacklist LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 12
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemaLite;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    .line 13
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->loadSchemaForFullRuntime()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist full()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation

    .line 32
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    if-eqz v0, :cond_7

    .line 35
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    return-object v0

    .line 33
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Protobuf runtime is not correctly loaded."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist lite()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation

    .line 28
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ExtensionSchemas;->LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;

    return-object v0
.end method

.method private static blacklist loadSchemaForFullRuntime()Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation

    .line 16
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 17
    return-object v1

    .line 20
    :cond_6
    :try_start_6
    const-string v0, "com.google.protobuf.ExtensionSchemaFull"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 21
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1b} :catch_1c

    return-object v2

    .line 22
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_1c
    move-exception v0

    .line 23
    .local v0, "e":Ljava/lang/Exception;
    return-object v1
.end method
