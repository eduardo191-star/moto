.class public final synthetic Ljava/lang/VirtualThread$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/concurrent/ForkJoinPool;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/concurrent/ForkJoinPool;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda5;->f$0:Ljava/util/concurrent/ForkJoinPool;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda5;->f$0:Ljava/util/concurrent/ForkJoinPool;

    invoke-static {v0}, Ljava/lang/VirtualThread;->lambda$createDefaultScheduler$0(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;

    move-result-object v0

    return-object v0
.end method
