.class public final Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 286
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCost(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;
    .registers 3

    .line 348
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 349
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-static {v0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->-$$Nest$msetCost(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;I)V

    return-object p0
.end method

.method public setTimestamp(J)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;
    .registers 4

    .line 384
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 385
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-static {v0, p1, p2}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->-$$Nest$msetTimestamp(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;J)V

    return-object p0
.end method

.method public setUid(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry$Builder;
    .registers 3

    .line 312
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 313
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    invoke-static {v0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->-$$Nest$msetUid(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;I)V

    return-object p0
.end method
