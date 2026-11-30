.class public final Lcom/android/server/art/proto/Int32Value$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Int32Value.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/Int32Value;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 146
    invoke-static {}, Lcom/android/server/art/proto/Int32Value;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/Int32Value;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/proto/Int32Value-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/Int32Value$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setValue(I)Lcom/android/server/art/proto/Int32Value$Builder;
    .registers 3

    .line 164
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 165
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/art/proto/Int32Value;

    invoke-static {v0, p1}, Lcom/android/server/art/proto/Int32Value;->-$$Nest$msetValue(Lcom/android/server/art/proto/Int32Value;I)V

    return-object p0
.end method
