.class final Ljava/util/stream/GathererImpl;
.super Ljava/lang/Record;
.source "GathererImpl.java"

# interfaces
.implements Ljava/util/stream/Gatherer;


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "initializer",
        "integrator",
        "combiner",
        "finisher"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/function/Supplier<",
                "TA;>;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/stream/Gatherer$Integrator<",
                "TA;TT;TR;>;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/function/BinaryOperator<",
                "TA;>;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/function/BiConsumer<",
                "TA;",
                "Ljava/util/stream/Gatherer$Downstream<",
                "-TR;>;>;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/function/Supplier;,
        Ljava/util/stream/Gatherer$Integrator;,
        Ljava/util/function/BinaryOperator;,
        Ljava/util/function/BiConsumer;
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
        "Ljava/lang/Record;",
        "Ljava/util/stream/Gatherer<",
        "TT;TA;TR;>;"
    }
.end annotation


# instance fields
.field private final blacklist combiner:Ljava/util/function/BinaryOperator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BinaryOperator<",
            "TA;>;"
        }
    .end annotation
.end field

.field private final blacklist finisher:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;"
        }
    .end annotation
.end field

.field private final blacklist initializer:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "TA;>;"
        }
    .end annotation
.end field

.field private final blacklist integrator:Ljava/util/stream/Gatherer$Integrator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "initializer",
            "integrator",
            "combiner",
            "finisher"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "TA;>;",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;",
            "Ljava/util/function/BinaryOperator<",
            "TA;>;",
            "Ljava/util/function/BiConsumer<",
            "TA;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;)V"
        }
    .end annotation

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    .local p1, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local p2, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .local p3, "combiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TA;>;"
    .local p4, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Ljava/util/stream/GathererImpl;->initializer:Ljava/util/function/Supplier;

    iput-object p2, p0, Ljava/util/stream/GathererImpl;->integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p3, p0, Ljava/util/stream/GathererImpl;->combiner:Ljava/util/function/BinaryOperator;

    iput-object p4, p0, Ljava/util/stream/GathererImpl;->finisher:Ljava/util/function/BiConsumer;

    return-void
.end method

.method static blacklist of(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)Ljava/util/stream/GathererImpl;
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
            "Ljava/util/stream/GathererImpl<",
            "TT;TA;TR;>;"
        }
    .end annotation

    .line 44
    .local p0, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local p1, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .local p2, "combiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TA;>;"
    .local p3, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    new-instance v0, Ljava/util/stream/GathererImpl;

    .line 45
    const-string v1, "initializer"

    invoke-static {p0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Ljava/util/function/Supplier;

    .line 46
    const-string v2, "integrator"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/util/stream/Gatherer$Integrator;

    .line 47
    const-string v3, "combiner"

    invoke-static {p2, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, Ljava/util/function/BinaryOperator;

    .line 48
    const-string v4, "finisher"

    invoke-static {p3, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v4, p3

    check-cast v4, Ljava/util/function/BiConsumer;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/stream/GathererImpl;-><init>(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)V

    .line 44
    return-object v0
.end method


# virtual methods
.method public whitelist test-api combiner()Ljava/util/function/BinaryOperator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BinaryOperator<",
            "TA;>;"
        }
    .end annotation

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererImpl;->combiner:Ljava/util/function/BinaryOperator;

    return-object v0
.end method

.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    invoke-custom {p0, p1}, call_site_3("equals", (Ljava/util/stream/GathererImpl;Ljava/lang/Object;)Z, Ljava/util/stream/GathererImpl;, "initializer;integrator;combiner;finisher", instance-get@Ljava/util/stream/GathererImpl;->initializer:Ljava/util/function/Supplier;, instance-get@Ljava/util/stream/GathererImpl;->integrator:Ljava/util/stream/Gatherer$Integrator;, instance-get@Ljava/util/stream/GathererImpl;->combiner:Ljava/util/function/BinaryOperator;, instance-get@Ljava/util/stream/GathererImpl;->finisher:Ljava/util/function/BiConsumer;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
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

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererImpl;->finisher:Ljava/util/function/BiConsumer;

    return-object v0
.end method

.method public final whitelist test-api hashCode()I
    .registers 2

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    invoke-custom {p0}, call_site_4("hashCode", (Ljava/util/stream/GathererImpl;)I, Ljava/util/stream/GathererImpl;, "initializer;integrator;combiner;finisher", instance-get@Ljava/util/stream/GathererImpl;->initializer:Ljava/util/function/Supplier;, instance-get@Ljava/util/stream/GathererImpl;->integrator:Ljava/util/stream/Gatherer$Integrator;, instance-get@Ljava/util/stream/GathererImpl;->combiner:Ljava/util/function/BinaryOperator;, instance-get@Ljava/util/stream/GathererImpl;->finisher:Ljava/util/function/BiConsumer;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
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

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererImpl;->initializer:Ljava/util/function/Supplier;

    return-object v0
.end method

.method public whitelist test-api integrator()Ljava/util/stream/Gatherer$Integrator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;"
        }
    .end annotation

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererImpl;->integrator:Ljava/util/stream/Gatherer$Integrator;

    return-object v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 33
    .local p0, "this":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;TA;TR;>;"
    invoke-custom {p0}, call_site_5("toString", (Ljava/util/stream/GathererImpl;)Ljava/lang/String;, Ljava/util/stream/GathererImpl;, "initializer;integrator;combiner;finisher", instance-get@Ljava/util/stream/GathererImpl;->initializer:Ljava/util/function/Supplier;, instance-get@Ljava/util/stream/GathererImpl;->integrator:Ljava/util/stream/Gatherer$Integrator;, instance-get@Ljava/util/stream/GathererImpl;->combiner:Ljava/util/function/BinaryOperator;, instance-get@Ljava/util/stream/GathererImpl;->finisher:Ljava/util/function/BiConsumer;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
