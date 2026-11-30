.class public final synthetic Ljava/lang/VirtualThread$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Ljava/util/concurrent/ForkJoinPool;

    invoke-static {p1}, Ljava/lang/VirtualThread;->lambda$createDefaultScheduler$3(Ljava/util/concurrent/ForkJoinPool;)Z

    move-result p1

    return p1
.end method
