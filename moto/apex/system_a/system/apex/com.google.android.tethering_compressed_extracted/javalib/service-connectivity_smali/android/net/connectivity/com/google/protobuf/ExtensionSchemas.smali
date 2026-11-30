.class abstract Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;
.super Ljava/lang/Object;
.source "ExtensionSchemas.java"


# static fields
.field private static final FULL_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

.field private static final LITE_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemaLite;

    invoke-direct {v0}, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemaLite;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;->LITE_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

    .line 13
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;->loadSchemaForFullRuntime()Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;->FULL_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

    return-void
.end method

.method static full()Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;
    .registers 1

    .line 32
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;->FULL_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

    if-eqz v0, :cond_5

    return-object v0

    .line 33
    :cond_5
    const-string v0, "Protobuf runtime is not correctly loaded."

    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method static lite()Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;
    .registers 1

    .line 28
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchemas;->LITE_SCHEMA:Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;

    return-object v0
.end method

.method private static loadSchemaForFullRuntime()Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;
    .registers 3

    .line 16
    sget-boolean v0, Landroid/net/connectivity/com/google/protobuf/Android;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 20
    :cond_6
    :try_start_6
    const-string v0, "com.google.protobuf.ExtensionSchemaFull"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x0

    .line 21
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/google/protobuf/ExtensionSchema;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_19} :catch_1a

    return-object v0

    :catch_1a
    return-object v1
.end method
