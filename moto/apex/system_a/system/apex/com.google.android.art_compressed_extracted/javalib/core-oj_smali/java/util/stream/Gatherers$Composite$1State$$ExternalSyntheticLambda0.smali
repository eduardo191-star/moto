.class public final synthetic Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/stream/Gatherer$Downstream;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/stream/Gatherers$Composite$1State;

.field public final synthetic blacklist f$1:Ljava/util/stream/Gatherer$Downstream;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;->f$0:Ljava/util/stream/Gatherers$Composite$1State;

    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;->f$1:Ljava/util/stream/Gatherer$Downstream;

    return-void
.end method


# virtual methods
.method public final whitelist test-api push(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;->f$0:Ljava/util/stream/Gatherers$Composite$1State;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;->f$1:Ljava/util/stream/Gatherer$Downstream;

    invoke-static {v0, v1, p1}, Ljava/util/stream/Gatherers$Composite$1State;->$r8$lambda$EryGfDP2daLRpXOXzZfxLBeK9g4(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
