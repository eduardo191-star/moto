.class final enum Ljava/util/stream/Gatherers$Value;
.super Ljava/lang/Enum;
.source "Gatherers.java"

# interfaces
.implements Ljava/util/function/Supplier;
.implements Ljava/util/function/BinaryOperator;
.implements Ljava/util/function/BiConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/Gatherers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Value"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljava/util/stream/Gatherers$Value;",
        ">;",
        "Ljava/util/function/Supplier;",
        "Ljava/util/function/BinaryOperator;",
        "Ljava/util/function/BiConsumer;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Ljava/util/stream/Gatherers$Value;

.field public static final enum blacklist DEFAULT:Ljava/util/stream/Gatherers$Value;


# instance fields
.field final blacklist statelessCombiner:Ljava/util/function/BinaryOperator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BinaryOperator<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic blacklist $values()[Ljava/util/stream/Gatherers$Value;
    .registers 1

    .line 471
    sget-object v0, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    filled-new-array {v0}, [Ljava/util/stream/Gatherers$Value;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 473
    new-instance v0, Ljava/util/stream/Gatherers$Value;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/stream/Gatherers$Value;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    .line 471
    invoke-static {}, Ljava/util/stream/Gatherers$Value;->$values()[Ljava/util/stream/Gatherers$Value;

    move-result-object v0

    sput-object v0, Ljava/util/stream/Gatherers$Value;->$VALUES:[Ljava/util/stream/Gatherers$Value;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 472
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 475
    new-instance p1, Ljava/util/stream/Gatherers$Value$1;

    invoke-direct {p1, p0}, Ljava/util/stream/Gatherers$Value$1;-><init>(Ljava/util/stream/Gatherers$Value;)V

    iput-object p1, p0, Ljava/util/stream/Gatherers$Value;->statelessCombiner:Ljava/util/function/BinaryOperator;

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Ljava/util/stream/Gatherers$Value;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 471
    const-class v0, Ljava/util/stream/Gatherers$Value;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Gatherers$Value;

    return-object v0
.end method

.method public static blacklist values()[Ljava/util/stream/Gatherers$Value;
    .registers 1

    .line 471
    sget-object v0, Ljava/util/stream/Gatherers$Value;->$VALUES:[Ljava/util/stream/Gatherers$Value;

    invoke-virtual {v0}, [Ljava/util/stream/Gatherers$Value;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/stream/Gatherers$Value;

    return-object v0
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .param p1, "state"    # Ljava/lang/Object;
    .param p2, "downstream"    # Ljava/lang/Object;

    .line 480
    return-void
.end method

.method public whitelist test-api apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p1, "left"    # Ljava/lang/Object;
    .param p2, "right"    # Ljava/lang/Object;

    .line 484
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This combiner cannot be used!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist combiner()Ljava/util/function/BinaryOperator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/BinaryOperator<",
            "TT;>;"
        }
    .end annotation

    .line 496
    return-object p0
.end method

.method blacklist finisher()Ljava/util/function/BiConsumer;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/BiConsumer<",
            "TT;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;>;"
        }
    .end annotation

    .line 501
    return-object p0
.end method

.method public whitelist test-api get()Ljava/lang/Object;
    .registers 2

    .line 488
    const/4 v0, 0x0

    return-object v0
.end method

.method blacklist initializer()Ljava/util/function/Supplier;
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

    .line 492
    return-object p0
.end method
