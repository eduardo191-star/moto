.class public final Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;
.source "Verifier.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1561
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/proto/Verifier-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;
    .registers 3

    .line 1587
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1588
    iget-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->-$$Nest$msetAllow(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;Z)V

    return-object p0
.end method

.method public setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;
    .registers 3

    .line 1644
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1645
    iget-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->-$$Nest$msetClassName(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;Ljava/lang/String;)V

    return-object p0
.end method
