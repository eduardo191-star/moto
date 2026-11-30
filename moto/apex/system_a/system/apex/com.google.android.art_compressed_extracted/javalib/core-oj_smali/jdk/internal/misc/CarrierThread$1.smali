.class Ljdk/internal/misc/CarrierThread$1;
.super Ljava/lang/Object;
.source "CarrierThread.java"

# interfaces
.implements Ljava/security/PrivilegedAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljdk/internal/misc/CarrierThread;->carrierThreadGroup()Ljava/lang/ThreadGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/security/PrivilegedAction<",
        "Ljava/lang/ThreadGroup;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic whitelist test-api run()Ljava/lang/Object;
    .registers 2

    .line 97
    invoke-virtual {p0}, Ljdk/internal/misc/CarrierThread$1;->run()Ljava/lang/ThreadGroup;

    move-result-object v0

    return-object v0
.end method

.method public blacklist run()Ljava/lang/ThreadGroup;
    .registers 4

    .line 99
    invoke-static {}, Ljdk/internal/misc/CarrierThread;->-$$Nest$sfgetJLA()Ljava/lang/JavaLangAccess;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    .line 100
    .local v0, "group":Ljava/lang/ThreadGroup;
    :goto_c
    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v1

    move-object v2, v1

    .local v2, "p":Ljava/lang/ThreadGroup;
    if-eqz v1, :cond_15

    .line 101
    move-object v0, v2

    goto :goto_c

    .line 100
    :cond_15
    nop

    .line 102
    .end local v2    # "p":Ljava/lang/ThreadGroup;
    new-instance v1, Ljava/lang/ThreadGroup;

    const-string v2, "CarrierThreads"

    invoke-direct {v1, v0, v2}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    .line 103
    .local v1, "carrierThreadsGroup":Ljava/lang/ThreadGroup;
    return-object v1
.end method
