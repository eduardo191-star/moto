.class public final synthetic Ljava/lang/VirtualThread$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;

    invoke-static {v0}, Ljava/lang/VirtualThread;->lambda$createDefaultScheduler$4(Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;)Ljava/util/concurrent/ForkJoinPool;

    move-result-object v0

    return-object v0
.end method
