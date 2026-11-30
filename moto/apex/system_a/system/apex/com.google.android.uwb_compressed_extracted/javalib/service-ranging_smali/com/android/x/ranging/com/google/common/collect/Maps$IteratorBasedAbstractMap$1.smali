.class Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap$1;
.super Lcom/android/x/ranging/com/google/common/collect/Maps$EntrySet;
.source "Maps.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;)V
    .registers 2

    .line 3708
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap$1;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps$EntrySet;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 3716
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap$1;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;->entryIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method map()Ljava/util/Map;
    .registers 1

    .line 3711
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap$1;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$IteratorBasedAbstractMap;

    return-object p0
.end method
