.class public final Lcom/android/server/nearby/util/identity/CallerIdentity;
.super Ljava/lang/Object;
.source "CallerIdentity.java"


# instance fields
.field private final mAttributionTag:Ljava/lang/String;

.field private final mPackageName:Ljava/lang/String;

.field private final mPid:I

.field private final mUid:I


# direct methods
.method private constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    .line 83
    iput p2, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPid:I

    .line 84
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    .line 85
    iput-object p4, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    return-void
.end method

.method private static contains([Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 155
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static forTest(IILjava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;
    .registers 5

    .line 56
    new-instance v0, Lcom/android/server/nearby/util/identity/CallerIdentity;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/nearby/util/identity/CallerIdentity;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static fromBinder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;
    .registers 5

    .line 43
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    .line 47
    invoke-static {p1, p2}, Lcom/android/server/nearby/util/identity/CallerIdentity;->fromBinderUnsafe(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object p0

    return-object p0

    .line 45
    :cond_17
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "invalid package \""

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" for uid "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static fromBinderUnsafe(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;
    .registers 5

    .line 67
    new-instance v0, Lcom/android/server/nearby/util/identity/CallerIdentity;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-direct {v0, v1, v2, p0, p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static indexOf([Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    .line 164
    :goto_5
    array-length v2, p0

    if-ge v1, v2, :cond_14

    .line 165
    aget-object v2, p0, v1

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    return v1

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_14
    return v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 139
    :cond_4
    instance-of v1, p1, Lcom/android/server/nearby/util/identity/CallerIdentity;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 142
    :cond_a
    check-cast p1, Lcom/android/server/nearby/util/identity/CallerIdentity;

    .line 143
    iget v1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    iget v3, p1, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    if-ne v1, v3, :cond_2d

    iget v1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPid:I

    iget v3, p1, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPid:I

    if-ne v1, v3, :cond_2d

    iget-object v1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    .line 145
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    .line 146
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    return v0

    :cond_2d
    return v2
.end method

.method public getAttributionTag()Ljava/lang/String;
    .registers 1

    .line 105
    iget-object p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getPid()I
    .registers 1

    .line 95
    iget p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPid:I

    return p0
.end method

.method public getUid()I
    .registers 1

    .line 90
    iget p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 151
    iget v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 115
    iget-object v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    .line 116
    iget-object v1, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    if-eqz v1, :cond_11

    .line 117
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    .line 120
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 121
    iget v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mUid:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    iget-object v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    if-eqz v0, :cond_50

    .line 123
    const-string v0, "["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    iget-object v0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 127
    iget-object v2, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mAttributionTag:Ljava/lang/String;

    if-eqz v0, :cond_48

    .line 125
    iget-object p0, p0, Lcom/android/server/nearby/util/identity/CallerIdentity;->mPackageName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4b

    .line 127
    :cond_48
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :goto_4b
    const-string p0, "]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    :cond_50
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
