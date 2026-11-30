.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$AsyncRunner;


# instance fields
.field private requestCount:J

.field private final running:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 344
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->running:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public closeAll()V
    .registers 4

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->running:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p0, :cond_1a

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;

    .line 357
    invoke-virtual {v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;->close()V

    goto :goto_c

    :cond_1a
    return-void
.end method

.method public closed(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;)V
    .registers 2

    .line 363
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->running:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public exec(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ClientHandler;)V
    .registers 6

    .line 368
    iget-wide v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->requestCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->requestCount:J

    .line 369
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 v1, 0x1

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NanoHttpd Request Processor (#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->requestCount:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 372
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultAsyncRunner;->running:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
