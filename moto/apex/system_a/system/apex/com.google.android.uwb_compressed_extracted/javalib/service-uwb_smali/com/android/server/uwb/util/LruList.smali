.class public Lcom/android/server/uwb/util/LruList;
.super Ljava/lang/Object;
.source "LruList.java"


# instance fields
.field private mLinkedList:Ljava/util/LinkedList;

.field private mSize:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lcom/android/server/uwb/util/LruList;->mSize:I

    .line 42
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_25

    .line 56
    :cond_3
    iget-object v0, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_10

    .line 58
    iget-object v1, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    .line 60
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 61
    :goto_15
    iget-object p1, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    iget v0, p0, Lcom/android/server/uwb/util/LruList;->mSize:I

    if-le p1, v0, :cond_25

    .line 62
    iget-object p1, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_15

    :cond_25
    :goto_25
    return-void
.end method

.method public getEntries()Ljava/util/List;
    .registers 2

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/uwb/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method
