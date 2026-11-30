.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
.super Ljava/lang/Object;
.source "MdnsAdvertisingOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mIsOffloadOnly:Z

.field private mIsOnlyUpdate:Z

.field private mSkipProbing:Z

.field private mSkipSubtypeAnnouncements:Z

.field private mTtl:Ljava/time/Duration;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 156
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOnlyUpdate:Z

    .line 157
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipProbing:Z

    .line 158
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipSubtypeAnnouncements:Z

    .line 159
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOffloadOnly:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
    .registers 7

    .line 210
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOnlyUpdate:Z

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mTtl:Ljava/time/Duration;

    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipProbing:Z

    iget-boolean v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipSubtypeAnnouncements:Z

    iget-boolean v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOffloadOnly:Z

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;-><init>(ZLjava/time/Duration;ZZZ)V

    return-object v0
.end method

.method public setIsOnlyUpdate(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 170
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOnlyUpdate:Z

    return-object p0
.end method

.method public setOffloadOnly(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 202
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mIsOffloadOnly:Z

    return-object p0
.end method

.method public setSkipProbing(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 186
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipProbing:Z

    return-object p0
.end method

.method public setSkipSubtypeAnnouncements(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 194
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mSkipSubtypeAnnouncements:Z

    return-object p0
.end method

.method public setTtl(Ljava/time/Duration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;
    .registers 2

    .line 178
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->mTtl:Ljava/time/Duration;

    return-object p0
.end method
