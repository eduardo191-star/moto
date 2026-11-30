.class public interface abstract Ljava/util/stream/Gatherer$Integrator;
.super Ljava/lang/Object;
.source "Gatherer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/Gatherer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Integrator"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/stream/Gatherer$Integrator$Greedy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<A:",
        "Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# direct methods
.method public static whitelist test-api of(Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer$Integrator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;)",
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;"
        }
    .end annotation

    .line 554
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    return-object p0
.end method

.method public static whitelist test-api ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer$Integrator$Greedy<",
            "TA;TT;TR;>;)",
            "Ljava/util/stream/Gatherer$Integrator$Greedy<",
            "TA;TT;TR;>;"
        }
    .end annotation

    .line 569
    .local p0, "greedy":Ljava/util/stream/Gatherer$Integrator$Greedy;, "Ljava/util/stream/Gatherer$Integrator$Greedy<TA;TT;TR;>;"
    return-object p0
.end method


# virtual methods
.method public abstract whitelist test-api integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TT;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;)Z"
        }
    .end annotation
.end method
