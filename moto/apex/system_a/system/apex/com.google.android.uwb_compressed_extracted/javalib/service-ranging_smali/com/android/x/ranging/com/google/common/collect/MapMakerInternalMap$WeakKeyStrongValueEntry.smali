.class Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;


# instance fields
.field private volatile value:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V
    .registers 4

    .line 791
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V

    const/4 p1, 0x0

    .line 788
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;)V
    .registers 5

    .line 785
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Ljava/lang/Object;
    .registers 1

    .line 785
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 785
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 797
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p0
.end method
