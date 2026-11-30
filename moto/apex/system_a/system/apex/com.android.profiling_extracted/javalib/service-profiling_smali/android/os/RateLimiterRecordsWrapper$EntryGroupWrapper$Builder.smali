.class public final Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "RateLimiterRecordsWrapper.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 663
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;
    .registers 3

    .line 711
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 712
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    invoke-static {v0, p1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->-$$Nest$maddEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)V

    return-object p0
.end method
