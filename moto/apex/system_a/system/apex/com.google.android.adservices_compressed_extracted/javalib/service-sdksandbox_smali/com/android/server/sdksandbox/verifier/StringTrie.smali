.class public Lcom/android/server/sdksandbox/verifier/StringTrie;
.super Ljava/lang/Object;
.source "StringTrie.java"


# instance fields
.field private mChildren:Ljava/util/Map;

.field private mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mValue:Ljava/lang/Object;

    .line 38
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public varargs put(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 85
    array-length v0, p2

    if-eqz v0, :cond_c

    .line 88
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 89
    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursivePut(Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 86
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "string list must be non-empty."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method recursivePut(Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;
    .registers 6

    .line 58
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 59
    iget-object p2, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mValue:Ljava/lang/Object;

    .line 60
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mValue:Ljava/lang/Object;

    return-object p2

    :cond_b
    const/4 v0, 0x0

    .line 63
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 64
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p2, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    .line 67
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/verifier/StringTrie;

    if-nez v1, :cond_2f

    .line 69
    new-instance v1, Lcom/android/server/sdksandbox/verifier/StringTrie;

    invoke-direct {v1}, Lcom/android/server/sdksandbox/verifier/StringTrie;-><init>()V

    .line 70
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_2f
    invoke-virtual {v1, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursivePut(Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .registers 7

    .line 97
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 98
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mValue:Ljava/lang/Object;

    return-object p0

    :cond_9
    const/4 v0, 0x0

    .line 101
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    .line 102
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {p2, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    .line 105
    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 106
    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/verifier/StringTrie;

    invoke-virtual {v2, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_30

    return-object v2

    .line 114
    :cond_30
    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    if-eqz p1, :cond_3e

    .line 116
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    :cond_3e
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6a

    .line 120
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/verifier/StringTrie;

    iget-object v1, v1, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 121
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/verifier/StringTrie;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 124
    :cond_65
    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 128
    :cond_6a
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/verifier/StringTrie;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_77
    return-object v3
.end method

.method public varargs retrieve(Ljava/util/List;[Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    if-eqz p2, :cond_13

    .line 162
    array-length v0, p2

    if-eqz v0, :cond_13

    .line 165
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    if-eqz p1, :cond_e

    .line 167
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 169
    :cond_e
    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->recursiveRetrieve(Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 163
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "string list must be non-empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public varargs retrieve([Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, v0, p1}, Lcom/android/server/sdksandbox/verifier/StringTrie;->retrieve(Ljava/util/List;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 174
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mValue:Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/StringTrie;->mChildren:Ljava/util/Map;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "{V: %s, C: %s}"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
