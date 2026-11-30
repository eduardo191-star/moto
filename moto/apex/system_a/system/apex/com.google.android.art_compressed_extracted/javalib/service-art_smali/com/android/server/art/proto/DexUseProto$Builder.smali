.class public final Lcom/android/server/art/proto/DexUseProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/DexUseProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 220
    invoke-static {}, Lcom/android/server/art/proto/DexUseProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/DexUseProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/DexUseProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/DexUseProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addPackageDexUse(Lcom/android/server/art/proto/PackageDexUseProto$Builder;)Lcom/android/server/art/proto/DexUseProto$Builder;
    .registers 3

    .line 286
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 287
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/DexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/DexUseProto;->-$$Nest$maddPackageDexUse(Lcom/android/server/art/proto/DexUseProto;Lcom/android/server/art/proto/PackageDexUseProto;)V

    return-object p0
.end method
