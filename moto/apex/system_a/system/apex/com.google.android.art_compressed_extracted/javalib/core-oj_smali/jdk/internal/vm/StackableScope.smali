.class public Ljdk/internal/vm/StackableScope;
.super Ljava/lang/Object;
.source "StackableScope.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;


# instance fields
.field private final blacklist owner:Ljava/lang/Thread;

.field private volatile blacklist previous:Ljdk/internal/vm/StackableScope;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 37
    nop

    .line 38
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/StackableScope;->JLA:Ljava/lang/JavaLangAccess;

    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 2

    .line 60
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljdk/internal/vm/StackableScope;-><init>(Z)V

    .line 61
    return-void
.end method

.method constructor blacklist <init>(Z)V
    .registers 3
    .param p1, "shared"    # Z

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    if-eqz p1, :cond_9

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    goto :goto_f

    .line 52
    :cond_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    .line 54
    :goto_f
    return-void
.end method

.method private static blacklist contains(Ljdk/internal/vm/StackableScope;)Z
    .registers 3
    .param p0, "scope"    # Ljdk/internal/vm/StackableScope;

    .line 239
    nop

    .line 240
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 241
    .local v0, "current":Ljdk/internal/vm/StackableScope;
    :goto_5
    if-eqz v0, :cond_e

    if-eq v0, p0, :cond_e

    .line 242
    invoke-virtual {v0}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    goto :goto_5

    .line 244
    :cond_e
    if-ne v0, p0, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    return v1
.end method

.method static blacklist head()Ljdk/internal/vm/StackableScope;
    .registers 2

    .line 251
    sget-object v0, Ljdk/internal/vm/StackableScope;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/JavaLangAccess;->headStackableScope(Ljava/lang/Thread;)Ljdk/internal/vm/StackableScope;

    move-result-object v0

    return-object v0
.end method

.method private blacklist next()Ljdk/internal/vm/StackableScope;
    .registers 3

    .line 200
    nop

    .line 201
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 202
    .local v0, "current":Ljdk/internal/vm/StackableScope;
    const/4 v1, 0x0

    .line 203
    .local v1, "next":Ljdk/internal/vm/StackableScope;
    :goto_6
    if-eq v0, p0, :cond_e

    .line 204
    move-object v1, v0

    .line 205
    invoke-virtual {v0}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    goto :goto_6

    .line 207
    :cond_e
    return-object v1
.end method

.method public static blacklist popAll()V
    .registers 3

    .line 149
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 150
    .local v0, "head":Ljdk/internal/vm/StackableScope;
    if-eqz v0, :cond_16

    .line 151
    move-object v1, v0

    .line 152
    .local v1, "current":Ljdk/internal/vm/StackableScope;
    :goto_7
    if-eqz v1, :cond_12

    .line 153
    nop

    .line 154
    invoke-virtual {v1}, Ljdk/internal/vm/StackableScope;->tryClose()Z

    .line 155
    invoke-virtual {v1}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v1

    goto :goto_7

    .line 157
    :cond_12
    const/4 v2, 0x0

    invoke-static {v2}, Ljdk/internal/vm/StackableScope;->setHead(Ljdk/internal/vm/StackableScope;)V

    .line 159
    .end local v1    # "current":Ljdk/internal/vm/StackableScope;
    :cond_16
    return-void
.end method

.method private static blacklist setHead(Ljdk/internal/vm/StackableScope;)V
    .registers 2
    .param p0, "scope"    # Ljdk/internal/vm/StackableScope;

    .line 258
    sget-object v0, Ljdk/internal/vm/StackableScope;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->setHeadStackableScope(Ljdk/internal/vm/StackableScope;)V

    .line 259
    return-void
.end method

.method private blacklist unlink()V
    .registers 3

    .line 225
    nop

    .line 226
    invoke-direct {p0}, Ljdk/internal/vm/StackableScope;->next()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 227
    .local v0, "next":Ljdk/internal/vm/StackableScope;
    if-nez v0, :cond_d

    .line 228
    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    invoke-static {v1}, Ljdk/internal/vm/StackableScope;->setHead(Ljdk/internal/vm/StackableScope;)V

    goto :goto_11

    .line 230
    :cond_d
    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    iput-object v1, v0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 232
    :goto_11
    const/4 v1, 0x0

    iput-object v1, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 233
    return-void
.end method


# virtual methods
.method public blacklist enclosingScope()Ljdk/internal/vm/StackableScope;
    .registers 4

    .line 165
    iget-object v0, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 166
    .local v0, "previous":Ljdk/internal/vm/StackableScope;
    if-eqz v0, :cond_5

    .line 167
    return-object v0

    .line 168
    :cond_5
    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    if-eqz v1, :cond_12

    .line 169
    sget-object v1, Ljdk/internal/vm/StackableScope;->JLA:Ljava/lang/JavaLangAccess;

    iget-object v2, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    invoke-virtual {v1, v2}, Ljava/lang/JavaLangAccess;->threadContainer(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    return-object v1

    .line 170
    :cond_12
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist enclosingScope(Ljava/lang/Class;)Ljdk/internal/vm/StackableScope;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljdk/internal/vm/StackableScope;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 177
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->enclosingScope()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 178
    .local v0, "current":Ljdk/internal/vm/StackableScope;
    :goto_4
    if-eqz v0, :cond_13

    .line 179
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 181
    move-object v1, v0

    .line 182
    .local v1, "tmp":Ljdk/internal/vm/StackableScope;, "TT;"
    return-object v1

    .line 184
    .end local v1    # "tmp":Ljdk/internal/vm/StackableScope;, "TT;"
    :cond_e
    invoke-virtual {v0}, Ljdk/internal/vm/StackableScope;->enclosingScope()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    goto :goto_4

    .line 186
    :cond_13
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist owner()Ljava/lang/Thread;
    .registers 2

    .line 67
    iget-object v0, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    return-object v0
.end method

.method public blacklist popForcefully()Z
    .registers 5
    .annotation runtime Ljdk/internal/vm/annotation/DontInline;
    .end annotation

    .line 120
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    if-ne v0, v1, :cond_35

    .line 122
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    .line 123
    .local v0, "head":Ljdk/internal/vm/StackableScope;
    if-ne v0, p0, :cond_18

    .line 124
    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    invoke-static {v1}, Ljdk/internal/vm/StackableScope;->setHead(Ljdk/internal/vm/StackableScope;)V

    .line 125
    const/4 v1, 0x0

    iput-object v1, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 126
    const/4 v1, 0x1

    return v1

    .line 130
    :cond_18
    invoke-static {p0}, Ljdk/internal/vm/StackableScope;->contains(Ljdk/internal/vm/StackableScope;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 131
    move-object v1, v0

    .line 132
    .local v1, "current":Ljdk/internal/vm/StackableScope;
    :goto_1f
    if-eq v1, p0, :cond_30

    .line 133
    invoke-virtual {v1}, Ljdk/internal/vm/StackableScope;->previous()Ljdk/internal/vm/StackableScope;

    move-result-object v2

    .line 135
    .local v2, "previous":Ljdk/internal/vm/StackableScope;
    invoke-virtual {v1}, Ljdk/internal/vm/StackableScope;->tryClose()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 136
    invoke-direct {v1}, Ljdk/internal/vm/StackableScope;->unlink()V

    .line 138
    :cond_2e
    move-object v1, v2

    .line 139
    .end local v2    # "previous":Ljdk/internal/vm/StackableScope;
    goto :goto_1f

    .line 140
    :cond_30
    invoke-direct {p0}, Ljdk/internal/vm/StackableScope;->unlink()V

    .line 142
    .end local v1    # "current":Ljdk/internal/vm/StackableScope;
    :cond_33
    const/4 v1, 0x0

    return v1

    .line 121
    .end local v0    # "head":Ljdk/internal/vm/StackableScope;
    :cond_35
    new-instance v0, Ljava/lang/WrongThreadException;

    const-string v1, "Not owner"

    invoke-direct {v0, v1}, Ljava/lang/WrongThreadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist previous()Ljdk/internal/vm/StackableScope;
    .registers 2

    .line 193
    iget-object v0, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    return-object v0
.end method

.method public blacklist push()Ljdk/internal/vm/StackableScope;
    .registers 3

    .line 75
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    if-ne v0, v1, :cond_12

    .line 77
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    iput-object v0, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 78
    invoke-static {p0}, Ljdk/internal/vm/StackableScope;->setHead(Ljdk/internal/vm/StackableScope;)V

    .line 79
    return-object p0

    .line 76
    :cond_12
    new-instance v0, Ljava/lang/WrongThreadException;

    const-string v1, "Not owner"

    invoke-direct {v0, v1}, Ljava/lang/WrongThreadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist tryClose()Z
    .registers 2

    .line 217
    nop

    .line 218
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist tryPop()Z
    .registers 3
    .annotation runtime Ljdk/internal/vm/annotation/DontInline;
    .end annotation

    .line 90
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Ljdk/internal/vm/StackableScope;->owner:Ljava/lang/Thread;

    if-ne v0, v1, :cond_1a

    .line 92
    invoke-static {}, Ljdk/internal/vm/StackableScope;->head()Ljdk/internal/vm/StackableScope;

    move-result-object v0

    if-ne v0, p0, :cond_18

    .line 93
    iget-object v0, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    invoke-static {v0}, Ljdk/internal/vm/StackableScope;->setHead(Ljdk/internal/vm/StackableScope;)V

    .line 94
    const/4 v0, 0x0

    iput-object v0, p0, Ljdk/internal/vm/StackableScope;->previous:Ljdk/internal/vm/StackableScope;

    .line 95
    const/4 v0, 0x1

    return v0

    .line 97
    :cond_18
    const/4 v0, 0x0

    return v0

    .line 91
    :cond_1a
    new-instance v0, Ljava/lang/WrongThreadException;

    const-string v1, "Not owner"

    invoke-direct {v0, v1}, Ljava/lang/WrongThreadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
