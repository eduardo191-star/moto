.class public final Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "PrimaryDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PrimaryDexUseProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 277
    invoke-static {}, Lcom/android/server/art/proto/PrimaryDexUseProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PrimaryDexUseProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/PrimaryDexUseProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addRecord(Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;)Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;
    .registers 3

    .line 412
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 413
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->-$$Nest$maddRecord(Lcom/android/server/art/proto/PrimaryDexUseProto;Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V

    return-object p0
.end method

.method public setDexFile(Ljava/lang/String;)Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;
    .registers 3

    .line 317
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 318
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PrimaryDexUseProto;->-$$Nest$msetDexFile(Lcom/android/server/art/proto/PrimaryDexUseProto;Ljava/lang/String;)V

    return-object p0
.end method
