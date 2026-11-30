.class public final Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SecondaryDexUseRecordProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/SecondaryDexUseRecordProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 341
    invoke-static {}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/SecondaryDexUseRecordProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setAbiName(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 3

    .line 527
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 528
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$msetAbiName(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V

    return-object p0
.end method

.method public setClassLoaderContext(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 3

    .line 478
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 479
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$msetClassLoaderContext(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V

    return-object p0
.end method

.method public setIsolatedProcess(Z)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 3

    .line 436
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 437
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$msetIsolatedProcess(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Z)V

    return-object p0
.end method

.method public setLastUsedAtMs(J)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 4

    .line 566
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 567
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$msetLastUsedAtMs(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;J)V

    return-object p0
.end method

.method public setLoadingPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;
    .registers 3

    .line 381
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 382
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->-$$Nest$msetLoadingPackageName(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;Ljava/lang/String;)V

    return-object p0
.end method
