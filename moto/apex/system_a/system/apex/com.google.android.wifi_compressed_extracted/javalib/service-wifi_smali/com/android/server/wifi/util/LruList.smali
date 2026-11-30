.class public Lcom/android/server/wifi/util/LruList;
.super Ljava/lang/Object;
.source "LruList.java"


# instance fields
.field private mLinkedList:Ljava/util/LinkedList;

.field private mSize:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/android/server/wifi/util/LruList;->mSize:I

    .line 40
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_25

    .line 54
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_10

    .line 56
    iget-object v1, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    .line 58
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 59
    :goto_15
    iget-object p1, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    iget v0, p0, Lcom/android/server/wifi/util/LruList;->mSize:I

    if-le p1, v0, :cond_25

    .line 60
    iget-object p1, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_15

    :cond_25
    :goto_25
    return-void
.end method

.method public getEntries()Ljava/util/List;
    .registers 2

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 2

    .line 99
    iget-object p0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public remove(Ljava/lang/Object;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_b

    .line 71
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_c

    :goto_b
    return-void

    .line 75
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public size()I
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/util/LruList;->mLinkedList:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    return p0
.end method
