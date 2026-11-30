.class abstract Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;
.super Ljava/lang/Object;
.source "NewInstanceSchemas.java"


# static fields
.field private static final FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

.field private static final LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->loadSchemaForFullRuntime()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    .line 13
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemaLite;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemaLite;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    return-void
.end method

.method static full()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;
    .registers 1

    .line 16
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->FULL_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    return-object v0
.end method

.method static lite()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;
    .registers 1

    .line 20
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemas;->LITE_SCHEMA:Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;

    return-object v0
.end method

.method private static loadSchemaForFullRuntime()Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;
    .registers 3

    const/4 v0, 0x0

    .line 25
    :try_start_1
    const-string v1, "com.android.server.deviceconfig.internal.protobuf.NewInstanceSchemaFull"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 26
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_14} :catch_15

    return-object v1

    :catch_15
    return-object v0
.end method
