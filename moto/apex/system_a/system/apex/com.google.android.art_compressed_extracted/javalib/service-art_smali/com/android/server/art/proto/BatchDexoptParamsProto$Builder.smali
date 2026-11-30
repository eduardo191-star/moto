.class public final Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "BatchDexoptParamsProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/BatchDexoptParamsProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 323
    invoke-static {}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/BatchDexoptParamsProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/BatchDexoptParamsProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAllPackage(Ljava/lang/Iterable;)Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;
    .registers 3

    .line 422
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 423
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->-$$Nest$maddAllPackage(Lcom/android/server/art/proto/BatchDexoptParamsProto;Ljava/lang/Iterable;)V

    return-object p0
.end method

.method public setDexoptParams(Lcom/android/server/art/proto/DexoptParamsProto;)Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;
    .registers 3

    .line 485
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 486
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->-$$Nest$msetDexoptParams(Lcom/android/server/art/proto/BatchDexoptParamsProto;Lcom/android/server/art/proto/DexoptParamsProto;)V

    return-object p0
.end method
