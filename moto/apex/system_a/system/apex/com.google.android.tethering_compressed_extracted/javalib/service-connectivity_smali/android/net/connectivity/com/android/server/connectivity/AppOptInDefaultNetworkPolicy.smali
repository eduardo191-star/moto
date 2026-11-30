.class public Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;
.super Ljava/lang/Object;
.source "AppOptInDefaultNetworkPolicy.java"


# static fields
.field public static final POLICY_NONE:I = 0x0

.field public static final POLICY_OTT:I = 0x4

.field public static final POLICY_SATELLITE_OPT_IN:I = 0x2

.field public static final POLICY_SATELLITE_ROLE_SMS:I = 0x1


# instance fields
.field private final mPolicyFlags:I

.field private final mUids:Ljava/util/Set;


# direct methods
.method public constructor <init>(ILjava/util/Set;)V
    .registers 3

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    .line 80
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 103
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 104
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;

    .line 105
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 110
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isOtt()Z
    .registers 1

    .line 92
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isSatelliteOptIn()Z
    .registers 1

    .line 84
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isSatelliteRoleSms()Z
    .registers 2

    .line 88
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppOptInDefaultNetworkPolicy{policyFlags="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mPolicyFlags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public uids()Ljava/util/Set;
    .registers 1

    .line 97
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkPolicy;->mUids:Ljava/util/Set;

    return-object p0
.end method
