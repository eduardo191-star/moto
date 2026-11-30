.class final Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$DescendingMap;
.super Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;
.source "AbstractNavigableMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;


# direct methods
.method private constructor <init>(Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;)V
    .registers 2

    .line 175
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$1;)V
    .registers 3

    .line 175
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$DescendingMap;-><init>(Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;)V

    return-void
.end method


# virtual methods
.method entryIterator()Ljava/util/Iterator;
    .registers 1

    .line 183
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;->descendingEntryIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method forward()Ljava/util/NavigableMap;
    .registers 1

    .line 178
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/x/ranging/com/google/common/collect/AbstractNavigableMap;

    return-object p0
.end method
