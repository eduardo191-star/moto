.class public final Lcom/android/role/persistence/RolesState;
.super Ljava/lang/Object;
.source "RolesState.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# instance fields
.field private final mActiveUserIds:Ljava/util/Map;

.field private final mFallbackEnabledRoles:Ljava/util/Set;

.field private final mPackagesHash:Ljava/lang/String;

.field private final mRoles:Ljava/util/Map;

.field private final mVersion:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 77
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/role/persistence/RolesState;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 91
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/role/persistence/RolesState;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput p1, p0, Lcom/android/role/persistence/RolesState;->mVersion:I

    .line 108
    iput-object p2, p0, Lcom/android/role/persistence/RolesState;->mPackagesHash:Ljava/lang/String;

    .line 109
    iput-object p3, p0, Lcom/android/role/persistence/RolesState;->mRoles:Ljava/util/Map;

    .line 110
    iput-object p4, p0, Lcom/android/role/persistence/RolesState;->mFallbackEnabledRoles:Ljava/util/Set;

    .line 111
    iput-object p5, p0, Lcom/android/role/persistence/RolesState;->mActiveUserIds:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_41

    .line 170
    const-class v2, Lcom/android/role/persistence/RolesState;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_41

    .line 173
    :cond_10
    check-cast p1, Lcom/android/role/persistence/RolesState;

    .line 174
    iget v2, p0, Lcom/android/role/persistence/RolesState;->mVersion:I

    iget v3, p1, Lcom/android/role/persistence/RolesState;->mVersion:I

    if-ne v2, v3, :cond_41

    iget-object v2, p0, Lcom/android/role/persistence/RolesState;->mPackagesHash:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/persistence/RolesState;->mPackagesHash:Ljava/lang/String;

    .line 175
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    iget-object v2, p0, Lcom/android/role/persistence/RolesState;->mRoles:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/role/persistence/RolesState;->mRoles:Ljava/util/Map;

    .line 176
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    iget-object v2, p0, Lcom/android/role/persistence/RolesState;->mFallbackEnabledRoles:Ljava/util/Set;

    iget-object v3, p1, Lcom/android/role/persistence/RolesState;->mFallbackEnabledRoles:Ljava/util/Set;

    .line 177
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mActiveUserIds:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/role/persistence/RolesState;->mActiveUserIds:Ljava/util/Map;

    .line 178
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    return v0

    :cond_41
    :goto_41
    return v1
.end method

.method public getActiveUserIds()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mActiveUserIds:Ljava/util/Map;

    return-object p0
.end method

.method public getFallbackEnabledRoles()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 151
    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mFallbackEnabledRoles:Ljava/util/Set;

    return-object p0
.end method

.method public getPackagesHash()Ljava/lang/String;
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mPackagesHash:Ljava/lang/String;

    return-object p0
.end method

.method public getRoles()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 140
    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mRoles:Ljava/util/Map;

    return-object p0
.end method

.method public getVersion()I
    .registers 1

    .line 120
    iget p0, p0, Lcom/android/role/persistence/RolesState;->mVersion:I

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 183
    iget v0, p0, Lcom/android/role/persistence/RolesState;->mVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/role/persistence/RolesState;->mPackagesHash:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/role/persistence/RolesState;->mRoles:Ljava/util/Map;

    iget-object v3, p0, Lcom/android/role/persistence/RolesState;->mFallbackEnabledRoles:Ljava/util/Set;

    iget-object p0, p0, Lcom/android/role/persistence/RolesState;->mActiveUserIds:Ljava/util/Map;

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
