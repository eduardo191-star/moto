.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
.super Ljava/lang/Object;
.source "MdnsAdvertisingOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    }
.end annotation


# instance fields
.field private final mIsOffloadOnly:Z

.field private final mIsOnlyUpdate:Z

.field private final mSkipProbing:Z

.field private final mSkipSubtypeAnnouncements:Z

.field private final mTtl:Ljava/time/Duration;


# direct methods
.method constructor <init>(ZLjava/time/Duration;ZZZ)V
    .registers 6

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    .line 47
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    .line 48
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    .line 49
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    .line 50
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 57
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions-IA;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 110
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 113
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    .line 114
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    iget-boolean v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    if-ne v1, v3, :cond_2f

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    iget-boolean v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    if-ne v1, v3, :cond_2f

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    iget-boolean v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    if-ne v1, v3, :cond_2f

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    iget-boolean v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    if-ne v1, v3, :cond_2f

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    .line 118
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    return v0

    :cond_2f
    return v2
.end method

.method public getTtl()Ljava/time/Duration;
    .registers 1

    .line 96
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 124
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    .line 125
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 124
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isOffloadOnly()Z
    .registers 1

    .line 88
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    return p0
.end method

.method public isOnlyUpdate()Z
    .registers 1

    .line 74
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    return p0
.end method

.method public skipProbing()Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    return p0
.end method

.method public skipSubtypeAnnouncements()Z
    .registers 1

    .line 103
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MdnsAdvertisingOptions{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOnlyUpdate:Z

    if-eqz v1, :cond_10

    .line 133
    const-string v1, " isOnlyUpdate"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    :cond_10
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipProbing:Z

    if-eqz v1, :cond_19

    .line 136
    const-string v1, " skipProbing"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    :cond_19
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mSkipSubtypeAnnouncements:Z

    if-eqz v1, :cond_22

    .line 139
    const-string v1, " skipSubtypeAnnouncements"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    :cond_22
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    if-eqz v1, :cond_30

    .line 142
    const-string v1, " ttl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mTtl:Ljava/time/Duration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 145
    :cond_30
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->mIsOffloadOnly:Z

    if-eqz p0, :cond_39

    .line 146
    const-string p0, " isOffloadOnly"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_39
    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
