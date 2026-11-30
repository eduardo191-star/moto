.class final Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$DescendingMap;
.super Lcom/android/server/deviceconfig/internal/common/collect/Maps$DescendingMap;
.source "AbstractNavigableMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DescendingMap"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;


# direct methods
.method private constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;)V
    .registers 2

    .line 175
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$DescendingMap;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$1;)V
    .registers 3

    .line 175
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$DescendingMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;)V

    return-void
.end method


# virtual methods
.method entryIterator()Ljava/util/Iterator;
    .registers 1

    .line 183
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;->descendingEntryIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method forward()Ljava/util/NavigableMap;
    .registers 1

    .line 178
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap$DescendingMap;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/AbstractNavigableMap;

    return-object p0
.end method
