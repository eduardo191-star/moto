.class public final Landroid/net/http/internal/org/chromium/base/UserDataHost;
.super Ljava/lang/Object;
.source "UserDataHost.java"


# instance fields
.field private final blacklist mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

.field private blacklist mUserDataMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/http/internal/org/chromium/base/UserData;",
            ">;",
            "Landroid/net/http/internal/org/chromium/base/UserData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    return-void
.end method

.method private blacklist checkThreadAndState()V
    .registers 3

    .line 64
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidThread()V

    .line 65
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    if-eqz v0, :cond_a

    .line 68
    return-void

    .line 66
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Operation is not allowed after destroy()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist destroy()V
    .registers 4

    .line 129
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/UserDataHost;->checkThreadAndState()V

    .line 133
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    .line 134
    .local v0, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Class<+Landroid/net/http/internal/org/chromium/base/UserData;>;Landroid/net/http/internal/org/chromium/base/UserData;>;"
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    .line 135
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/UserData;

    .local v2, "userData":Landroid/net/http/internal/org/chromium/base/UserData;
    invoke-interface {v2}, Landroid/net/http/internal/org/chromium/base/UserData;->destroy()V

    .end local v2    # "userData":Landroid/net/http/internal/org/chromium/base/UserData;
    goto :goto_10

    .line 136
    :cond_20
    return-void
.end method

.method public blacklist getUserData(Ljava/lang/Class;)Landroid/net/http/internal/org/chromium/base/UserData;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/org/chromium/base/UserData;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 96
    .local p1, "key":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/UserDataHost;->checkThreadAndState()V

    .line 97
    if-eqz p1, :cond_12

    .line 101
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/UserData;

    return-object v0

    .line 98
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public blacklist removeUserData(Ljava/lang/Class;)Landroid/net/http/internal/org/chromium/base/UserData;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/org/chromium/base/UserData;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 111
    .local p1, "key":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/UserDataHost;->checkThreadAndState()V

    .line 112
    if-eqz p1, :cond_1e

    .line 116
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/UserData;

    .line 117
    .local v0, "ret":Landroid/net/http/internal/org/chromium/base/UserData;
    if-eqz v0, :cond_16

    .line 120
    invoke-virtual {p1, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/UserData;

    return-object v1

    .line 118
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "UserData for the key is not present."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 113
    .end local v0    # "ret":Landroid/net/http/internal/org/chromium/base/UserData;
    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public blacklist setUserData(Ljava/lang/Class;Landroid/net/http/internal/org/chromium/base/UserData;)Landroid/net/http/internal/org/chromium/base/UserData;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/org/chromium/base/UserData;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 77
    .local p1, "key":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p2, "object":Landroid/net/http/internal/org/chromium/base/UserData;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/UserDataHost;->checkThreadAndState()V

    .line 78
    if-eqz p1, :cond_17

    if-eqz p2, :cond_17

    .line 82
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/UserDataHost;->mUserDataMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/base/UserDataHost;->getUserData(Ljava/lang/Class;)Landroid/net/http/internal/org/chromium/base/UserData;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/UserData;

    return-object v0

    .line 79
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method
