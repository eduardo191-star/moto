.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemas;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

.field public static final LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    :try_start_3
    const-string v1, "com.android.server.healthconnect.jarjar.protobuf.NewInstanceSchemaFull"

    .line 5
    .line 6
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const/4 v2, 0x0

    .line 11
    new-array v2, v2, [Ljava/lang/Class;

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_16} :catch_17

    .line 22
    .line 23
    move-object v0, v1

    .line 24
    :catch_17
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemas;->FULL_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 25
    .line 26
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemas;->LITE_SCHEMA:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 32
    .line 33
    return-void
.end method
