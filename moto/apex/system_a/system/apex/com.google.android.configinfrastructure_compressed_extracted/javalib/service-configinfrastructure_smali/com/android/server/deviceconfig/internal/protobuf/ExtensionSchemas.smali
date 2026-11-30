.class abstract Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;
.super Ljava/lang/Object;
.source "ExtensionSchemas.java"


# static fields
.field private static final FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

.field private static final LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemaLite;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemaLite;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    .line 13
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->loadSchemaForFullRuntime()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    return-void
.end method

.method static full()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;
    .registers 2

    .line 29
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    if-eqz v0, :cond_5

    return-object v0

    .line 30
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Protobuf runtime is not correctly loaded."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static lite()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;
    .registers 1

    .line 25
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;

    return-object v0
.end method

.method private static loadSchemaForFullRuntime()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;
    .registers 3

    const/4 v0, 0x0

    .line 17
    :try_start_1
    const-string v1, "com.android.server.deviceconfig.internal.protobuf.ExtensionSchemaFull"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 18
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_14} :catch_15

    return-object v1

    :catch_15
    return-object v0
.end method
