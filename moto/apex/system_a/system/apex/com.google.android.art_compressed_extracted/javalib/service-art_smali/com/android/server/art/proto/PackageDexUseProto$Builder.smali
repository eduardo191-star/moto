.class public final Lcom/android/server/art/proto/PackageDexUseProto$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "PackageDexUseProto.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PackageDexUseProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 375
    invoke-static {}, Lcom/android/server/art/proto/PackageDexUseProto;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PackageDexUseProto;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/PackageDexUseProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PackageDexUseProto$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addPrimaryDexUse(Lcom/android/server/art/proto/PrimaryDexUseProto$Builder;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;
    .registers 3

    .line 510
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 511
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/PrimaryDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->-$$Nest$maddPrimaryDexUse(Lcom/android/server/art/proto/PackageDexUseProto;Lcom/android/server/art/proto/PrimaryDexUseProto;)V

    return-object p0
.end method

.method public addSecondaryDexUse(Lcom/android/server/art/proto/SecondaryDexUseProto$Builder;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;
    .registers 3

    .line 612
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 613
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/SecondaryDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->-$$Nest$maddSecondaryDexUse(Lcom/android/server/art/proto/PackageDexUseProto;Lcom/android/server/art/proto/SecondaryDexUseProto;)V

    return-object p0
.end method

.method public setOwningPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;
    .registers 3

    .line 415
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 416
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/PackageDexUseProto;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/PackageDexUseProto;->-$$Nest$msetOwningPackageName(Lcom/android/server/art/proto/PackageDexUseProto;Ljava/lang/String;)V

    return-object p0
.end method
