.class public final synthetic Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    invoke-static {p1}, Lcom/android/server/art/ArtManagerLocal;->$r8$lambda$kNx0pke6avkHG0-MqksZ24YRF9Q(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z

    move-result p0

    return p0
.end method
