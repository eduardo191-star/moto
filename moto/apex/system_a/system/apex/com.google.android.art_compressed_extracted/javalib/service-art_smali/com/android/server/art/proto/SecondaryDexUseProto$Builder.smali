.class public final Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SecondaryDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/SecondaryDexUseProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 345
    invoke-static {}, Lcom/android/server/art/proto/SecondaryDexUseProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/SecondaryDexUseProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/SecondaryDexUseProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addRecord(Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
    .registers 3

    .line 551
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 552
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->-$$Nest$maddRecord(Lcom/android/server/art/proto/SecondaryDexUseProto;Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V

    return-object p0
.end method

.method public setDexFile(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
    .registers 3

    .line 385
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 386
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->-$$Nest$msetDexFile(Lcom/android/server/art/proto/SecondaryDexUseProto;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUserId(Lcom/android/server/art/proto/Int32Value$Builder;)Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;
    .registers 3

    .line 461
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 462
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/Int32Value;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/SecondaryDexUseProto;->-$$Nest$msetUserId(Lcom/android/server/art/proto/SecondaryDexUseProto;Lcom/android/server/art/proto/Int32Value;)V

    return-object p0
.end method
