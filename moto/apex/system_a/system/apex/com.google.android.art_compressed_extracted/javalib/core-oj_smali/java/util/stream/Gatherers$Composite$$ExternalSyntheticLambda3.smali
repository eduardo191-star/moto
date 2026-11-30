.class public final synthetic Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic blacklist f$0:Z

.field public final synthetic blacklist f$1:Ljava/util/function/Supplier;

.field public final synthetic blacklist f$10:Ljava/util/function/BiConsumer;

.field public final synthetic blacklist f$11:Ljava/util/stream/Gatherer$Integrator;

.field public final synthetic blacklist f$2:Z

.field public final synthetic blacklist f$3:Ljava/util/function/Supplier;

.field public final synthetic blacklist f$4:Ljava/util/function/BinaryOperator;

.field public final synthetic blacklist f$5:Ljava/util/function/BinaryOperator;

.field public final synthetic blacklist f$6:Ljava/util/stream/Gatherer$Integrator;

.field public final synthetic blacklist f$7:Z

.field public final synthetic blacklist f$8:Z

.field public final synthetic blacklist f$9:Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor blacklist <init>(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V
    .registers 13

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$0:Z

    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$1:Ljava/util/function/Supplier;

    iput-boolean p3, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$2:Z

    iput-object p4, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$3:Ljava/util/function/Supplier;

    iput-object p5, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$4:Ljava/util/function/BinaryOperator;

    iput-object p6, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$5:Ljava/util/function/BinaryOperator;

    iput-object p7, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$6:Ljava/util/stream/Gatherer$Integrator;

    iput-boolean p8, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$7:Z

    iput-boolean p9, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$8:Z

    iput-object p10, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$9:Ljava/util/function/BiConsumer;

    iput-object p11, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$10:Ljava/util/function/BiConsumer;

    iput-object p12, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$11:Ljava/util/stream/Gatherer$Integrator;

    return-void
.end method


# virtual methods
.method public final whitelist test-api get()Ljava/lang/Object;
    .registers 13

    .line 0
    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$0:Z

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$1:Ljava/util/function/Supplier;

    iget-boolean v2, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$2:Z

    iget-object v3, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$3:Ljava/util/function/Supplier;

    iget-object v4, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$4:Ljava/util/function/BinaryOperator;

    iget-object v5, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$5:Ljava/util/function/BinaryOperator;

    iget-object v6, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$6:Ljava/util/stream/Gatherer$Integrator;

    iget-boolean v7, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$7:Z

    iget-boolean v8, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$8:Z

    iget-object v9, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$9:Ljava/util/function/BiConsumer;

    iget-object v10, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$10:Ljava/util/function/BiConsumer;

    iget-object v11, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;->f$11:Ljava/util/stream/Gatherer$Integrator;

    invoke-static/range {v0 .. v11}, Ljava/util/stream/Gatherers$Composite;->lambda$impl$4(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherers$Composite$1State;

    move-result-object v0

    return-object v0
.end method
