.class public final Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "PrimaryDexUseRecordProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PrimaryDexUseRecordProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 243
    invoke-static {}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/PrimaryDexUseRecordProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setIsolatedProcess(Z)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
    .registers 3

    .line 338
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 339
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->-$$Nest$msetIsolatedProcess(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;Z)V

    return-object p0
.end method

.method public setLastUsedAtMs(J)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
    .registers 4

    .line 370
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 371
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->-$$Nest$msetLastUsedAtMs(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;J)V

    return-object p0
.end method

.method public setLoadingPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;
    .registers 3

    .line 283
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 284
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->-$$Nest$msetLoadingPackageName(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;Ljava/lang/String;)V

    return-object p0
.end method
