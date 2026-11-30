.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;
.super Ljava/lang/Object;
.source "NetworkPreferenceList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;
    }
.end annotation


# instance fields
.field private final mPreferences:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public isEmpty()Z
    .registers 1

    .line 89
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 94
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public minus(Ljava/lang/Object;)Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;
    .registers 5

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 80
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;

    .line 81
    invoke-interface {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 82
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 85
    :cond_25
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public plus(Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;)Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;
    .registers 3

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 69
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;->isCancel()Z

    move-result p0

    if-nez p0, :cond_10

    .line 70
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    :cond_10
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkPreferenceList\u00a0: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList;->mPreferences:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
