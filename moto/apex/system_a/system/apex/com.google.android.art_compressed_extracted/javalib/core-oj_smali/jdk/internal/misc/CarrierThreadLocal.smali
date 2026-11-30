.class public Ljdk/internal/misc/CarrierThreadLocal;
.super Ljava/lang/ThreadLocal;
.source "CarrierThreadLocal.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/ThreadLocal<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 55
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/CarrierThreadLocal;->JLA:Ljava/lang/JavaLangAccess;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 34
    .local p0, "this":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api get()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 38
    .local p0, "this":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    sget-object v0, Ljdk/internal/misc/CarrierThreadLocal;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->getCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist isPresent()Z
    .registers 2

    .line 52
    .local p0, "this":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    sget-object v0, Ljdk/internal/misc/CarrierThreadLocal;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->isCarrierThreadLocalPresent(Ljdk/internal/misc/CarrierThreadLocal;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api remove()V
    .registers 2

    .line 48
    .local p0, "this":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    sget-object v0, Ljdk/internal/misc/CarrierThreadLocal;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->removeCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;)V

    .line 49
    return-void
.end method

.method public whitelist test-api set(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 43
    .local p0, "this":Ljdk/internal/misc/CarrierThreadLocal;, "Ljdk/internal/misc/CarrierThreadLocal<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    sget-object v0, Ljdk/internal/misc/CarrierThreadLocal;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0, p1}, Ljava/lang/JavaLangAccess;->setCarrierThreadLocal(Ljdk/internal/misc/CarrierThreadLocal;Ljava/lang/Object;)V

    .line 44
    return-void
.end method
