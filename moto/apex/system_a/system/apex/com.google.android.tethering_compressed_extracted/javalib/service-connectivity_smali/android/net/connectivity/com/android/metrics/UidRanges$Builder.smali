.class public final Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "UidRanges.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/UidRanges;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 210
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/UidRanges;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/UidRanges;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/UidRanges-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addUidRange(Landroid/net/connectivity/com/android/metrics/UidRange;)Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;
    .registers 3

    .line 258
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 259
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/UidRanges;->-$$Nest$maddUidRange(Landroid/net/connectivity/com/android/metrics/UidRanges;Landroid/net/connectivity/com/android/metrics/UidRange;)V

    return-object p0
.end method
