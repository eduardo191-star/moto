.class Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$SerializedForm;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$SerializedForm;
.source "ImmutableBiMap.java"


# static fields
.field private static final serialVersionUID:J


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)V
    .registers 2

    .line 599
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$SerializedForm;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)V

    return-void
.end method


# virtual methods
.method makeBuilder(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;
    .registers 2

    .line 604
    new-instance p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;-><init>(I)V

    return-object p0
.end method

.method bridge synthetic makeBuilder(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 2

    .line 596
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$SerializedForm;->makeBuilder(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    move-result-object p0

    return-object p0
.end method
