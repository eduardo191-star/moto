.class public final Lcom/android/server/art/proto/DexoptParamsProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DexoptParamsProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/DexoptParamsProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 383
    invoke-static {}, Lcom/android/server/art/proto/DexoptParamsProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/DexoptParamsProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/DexoptParamsProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    .registers 3

    .line 487
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 488
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->-$$Nest$msetCompilerFilter(Lcom/android/server/art/proto/DexoptParamsProto;Ljava/lang/String;)V

    return-object p0
.end method

.method public setFlags(I)Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    .registers 3

    .line 421
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 422
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->-$$Nest$msetFlags(Lcom/android/server/art/proto/DexoptParamsProto;I)V

    return-object p0
.end method

.method public setPriorityClass(I)Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    .registers 3

    .line 554
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 555
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->-$$Nest$msetPriorityClass(Lcom/android/server/art/proto/DexoptParamsProto;I)V

    return-object p0
.end method

.method public setReason(Ljava/lang/String;)Lcom/android/server/art/proto/DexoptParamsProto$Builder;
    .registers 3

    .line 620
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 621
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/DexoptParamsProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/DexoptParamsProto;->-$$Nest$msetReason(Lcom/android/server/art/proto/DexoptParamsProto;Ljava/lang/String;)V

    return-object p0
.end method
