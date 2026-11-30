.class public final Landroid/net/connectivity/com/android/metrics/UidRange$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "UidRange.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/UidRange;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 191
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/UidRange;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/UidRange;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/UidRange-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setBegin(I)Landroid/net/connectivity/com/android/metrics/UidRange$Builder;
    .registers 3

    .line 217
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 218
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/UidRange;->-$$Nest$msetBegin(Landroid/net/connectivity/com/android/metrics/UidRange;I)V

    return-object p0
.end method

.method public setEnd(I)Landroid/net/connectivity/com/android/metrics/UidRange$Builder;
    .registers 3

    .line 253
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 254
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/UidRange;->-$$Nest$msetEnd(Landroid/net/connectivity/com/android/metrics/UidRange;I)V

    return-object p0
.end method
