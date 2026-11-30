.class public final synthetic Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic blacklist f$0:Ljava/io/PrintStream;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/io/PrintStream;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda1;->f$0:Ljava/io/PrintStream;

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda1;->f$0:Ljava/io/PrintStream;

    check-cast p1, Ljdk/internal/vm/ThreadContainer;

    invoke-static {v0, p1}, Ljdk/internal/vm/ThreadDumper;->lambda$dumpThreads$1(Ljava/io/PrintStream;Ljdk/internal/vm/ThreadContainer;)V

    return-void
.end method
