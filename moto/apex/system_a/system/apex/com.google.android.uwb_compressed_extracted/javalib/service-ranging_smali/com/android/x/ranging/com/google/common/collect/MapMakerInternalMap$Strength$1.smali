.class final enum Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Strength$1;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Strength;
.source "MapMakerInternalMap.java"


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 250
    invoke-direct {p0, p1, p2, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Strength;-><init>(Ljava/lang/String;ILcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;)V

    return-void
.end method


# virtual methods
.method defaultEquivalence()Lcom/android/x/ranging/com/google/common/base/Equivalence;
    .registers 1

    .line 253
    invoke-static {}, Lcom/android/x/ranging/com/google/common/base/Equivalence;->equals()Lcom/android/x/ranging/com/google/common/base/Equivalence;

    move-result-object p0

    return-object p0
.end method
