.class public abstract Lcom/android/server/appsearch/protobuf/ExtensionSchemas;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

.field public static final LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->LITE_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/appsearch/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    :try_start_a
    const-string v1, "com.android.server.appsearch.protobuf.ExtensionSchemaFull"

    .line 12
    .line 13
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const/4 v2, 0x0

    .line 18
    new-array v2, v2, [Ljava/lang/Class;

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1d} :catch_1e

    .line 29
    .line 30
    move-object v0, v1

    .line 31
    :catch_1e
    sput-object v0, Lcom/android/server/appsearch/protobuf/ExtensionSchemas;->FULL_SCHEMA:Lcom/android/server/appsearch/protobuf/ExtensionSchemaLite;

    .line 32
    .line 33
    return-void
.end method
