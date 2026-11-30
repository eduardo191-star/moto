.class public final synthetic Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;

    invoke-virtual {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;

    return-void
.end method
