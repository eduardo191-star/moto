.class abstract Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;
.super Ljava/lang/Object;
.source "ListFieldSchema.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaFull;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;
    }
.end annotation


# static fields
.field private static final FULL_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

.field private static final LITE_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaFull;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaFull;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$1;)V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->FULL_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    .line 24
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;

    invoke-direct {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$1;)V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->LITE_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$1;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;-><init>()V

    return-void
.end method

.method static full()Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;
    .registers 1

    .line 33
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->FULL_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    return-object v0
.end method

.method static lite()Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;
    .registers 1

    .line 37
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;->LITE_INSTANCE:Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;

    return-object v0
.end method


# virtual methods
.method abstract makeImmutableListAt(Ljava/lang/Object;J)V
.end method

.method abstract mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V
.end method

.method abstract mutableListAt(Ljava/lang/Object;J)Ljava/util/List;
.end method
