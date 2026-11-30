.class Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap$1EntrySetImpl;
.super Lcom/android/x/ranging/com/google/common/collect/Maps$EntrySet;
.source "Maps.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;)V
    .registers 2

    .line 4336
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap$1EntrySetImpl;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps$EntrySet;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 4344
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap$1EntrySetImpl;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;->entryIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method map()Ljava/util/Map;
    .registers 1

    .line 4339
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap$1EntrySetImpl;->this$0:Lcom/android/x/ranging/com/google/common/collect/Maps$DescendingMap;

    return-object p0
.end method
