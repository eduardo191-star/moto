.class public interface abstract Ljava/util/stream/Gatherer;
.super Ljava/lang/Object;
.source "Gatherer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/stream/Gatherer$Integrator;,
        Ljava/util/stream/Gatherer$Downstream;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public static whitelist test-api defaultCombiner()Ljava/util/function/BinaryOperator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/BinaryOperator<",
            "TA;>;"
        }
    .end annotation

    .line 299
    sget-object v0, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    invoke-virtual {v0}, Ljava/util/stream/Gatherers$Value;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api defaultFinisher()Ljava/util/function/BiConsumer;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;"
        }
    .end annotation

    .line 316
    sget-object v0, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    invoke-virtual {v0}, Ljava/util/stream/Gatherers$Value;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api defaultInitializer()Ljava/util/function/Supplier;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/Supplier<",
            "TA;>;"
        }
    .end annotation

    .line 284
    sget-object v0, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    invoke-virtual {v0}, Ljava/util/stream/Gatherers$Value;->initializer()Ljava/util/function/Supplier;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TA;>;",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;",
            "Ljava/util/function/BinaryOperator<",
            "TA;>;",
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;"
        }
    .end annotation

    .line 470
    .local p0, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local p1, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .local p2, "combiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TA;>;"
    .local p3, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    new-instance v0, Ljava/util/stream/GathererImpl;

    .line 471
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Ljava/util/function/Supplier;

    .line 472
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/util/stream/Gatherer$Integrator;

    .line 473
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, Ljava/util/function/BinaryOperator;

    .line 474
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, p3

    check-cast v4, Ljava/util/function/BiConsumer;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/stream/GathererImpl;-><init>(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)V

    .line 470
    return-object v0
.end method

.method public static whitelist test-api of(Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "Ljava/lang/Void;",
            "TT;TR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;",
            "Ljava/lang/Void;",
            "TR;>;"
        }
    .end annotation

    .line 421
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<Ljava/lang/Void;TT;TR;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    sget-object v1, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    iget-object v1, v1, Ljava/util/stream/Gatherers$Value;->statelessCombiner:Ljava/util/function/BinaryOperator;

    .line 424
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v2

    .line 420
    invoke-static {v0, p0, v1, v2}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api of(Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "Ljava/lang/Void;",
            "TT;TR;>;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/Void;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;",
            "Ljava/lang/Void;",
            "TR;>;"
        }
    .end annotation

    .line 443
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<Ljava/lang/Void;TT;TR;>;"
    .local p1, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/Void;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    sget-object v1, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    iget-object v1, v1, Ljava/util/stream/Gatherers$Value;->statelessCombiner:Ljava/util/function/BinaryOperator;

    .line 442
    invoke-static {v0, p0, v1, p1}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TA;>;",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;"
        }
    .end annotation

    .line 376
    .local p0, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local p1, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    nop

    .line 379
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    .line 380
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v1

    .line 376
    invoke-static {p0, p1, v0, v1}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TA;>;",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;",
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;"
        }
    .end annotation

    .line 401
    .local p0, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local p1, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .local p2, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    nop

    .line 404
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    .line 401
    invoke-static {p0, p1, v0, p2}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api ofSequential(Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "Ljava/lang/Void;",
            "TT;TR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;",
            "Ljava/lang/Void;",
            "TR;>;"
        }
    .end annotation

    .line 332
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<Ljava/lang/Void;TT;TR;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    .line 334
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v1

    .line 335
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v2

    .line 331
    invoke-static {v0, p0, v1, v2}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api ofSequential(Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "Ljava/lang/Void;",
            "TT;TR;>;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/Void;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;",
            "Ljava/lang/Void;",
            "TR;>;"
        }
    .end annotation

    .line 354
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<Ljava/lang/Void;TT;TR;>;"
    .local p1, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/Void;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    .line 356
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v1

    .line 353
    invoke-static {v0, p0, v1, p1}, Ljava/util/stream/Gatherer;->of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public whitelist test-api andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer<",
            "-TR;*+TRR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;*TRR;>;"
        }
    .end annotation

    .line 269
    .local p0, "this":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    .local p1, "that":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<-TR;*+TRR;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    invoke-static {p0, p1}, Ljava/util/stream/Gatherers$Composite;->of(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherers$Composite;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api combiner()Ljava/util/function/BinaryOperator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BinaryOperator<",
            "TA;>;"
        }
    .end annotation

    .line 236
    .local p0, "this":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api finisher()Ljava/util/function/BiConsumer;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;"
        }
    .end annotation

    .line 251
    .local p0, "this":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api initializer()Ljava/util/function/Supplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Supplier<",
            "TA;>;"
        }
    .end annotation

    .line 211
    .local p0, "this":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    return-object v0
.end method

.method public abstract whitelist test-api integrator()Ljava/util/stream/Gatherer$Integrator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;"
        }
    .end annotation
.end method
