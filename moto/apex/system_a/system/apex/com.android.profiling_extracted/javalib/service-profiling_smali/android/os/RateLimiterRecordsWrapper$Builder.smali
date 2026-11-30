.class public final Landroid/os/RateLimiterRecordsWrapper$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 984
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/RateLimiterRecordsWrapper$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setRecords(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)Landroid/os/RateLimiterRecordsWrapper$Builder;
    .registers 3

    .line 1006
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1007
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper;

    invoke-static {v0, p1}, Landroid/os/RateLimiterRecordsWrapper;->-$$Nest$msetRecords(Landroid/os/RateLimiterRecordsWrapper;Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)V

    return-object p0
.end method
