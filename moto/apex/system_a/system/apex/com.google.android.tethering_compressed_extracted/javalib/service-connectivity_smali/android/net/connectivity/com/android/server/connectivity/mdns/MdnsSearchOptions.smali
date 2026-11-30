.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
.super Ljava/lang/Object;
.source "MdnsSearchOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mInterfaceIndex:I

.field private final mNetwork:Landroid/net/Network;

.field private final numOfQueriesBeforeBackoff:I

.field private final onlyUseIpv6OnIpv6OnlyNetworks:Z

.field private final queryMode:I

.field private final removeExpiredService:Z

.field private final resolveInstanceName:Ljava/lang/String;

.field private final subtypes:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$1;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Ljava/util/List;IZLandroid/net/Network;ILjava/lang/String;ZI)V
    .registers 10

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->subtypes:Ljava/util/List;

    if-eqz p1, :cond_f

    .line 98
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 100
    :cond_f
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->queryMode:I

    .line 101
    iput-boolean p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    .line 102
    iput p8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff:I

    .line 103
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->removeExpiredService:Z

    .line 104
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mNetwork:Landroid/net/Network;

    .line 105
    iput p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mInterfaceIndex:I

    .line 106
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->resolveInstanceName:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 111
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions-IA;)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getInterfaceIndex()I
    .registers 1

    .line 174
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mInterfaceIndex:I

    return p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 162
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public getQueryMode()I
    .registers 1

    .line 131
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->queryMode:I

    return p0
.end method

.method public getResolveInstanceName()Ljava/lang/String;
    .registers 1

    .line 183
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->resolveInstanceName:Ljava/lang/String;

    return-object p0
.end method

.method public getSubtypes()Ljava/util/List;
    .registers 1

    .line 124
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->subtypes:Ljava/util/List;

    return-object p0
.end method

.method public numOfQueriesBeforeBackoff()I
    .registers 1

    .line 147
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff:I

    return p0
.end method

.method public onlyUseIpv6OnIpv6OnlyNetworks()Z
    .registers 1

    .line 139
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    return p0
.end method

.method public removeExpiredService()Z
    .registers 1

    .line 152
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->removeExpiredService:Z

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 193
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->subtypes:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 194
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->queryMode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    iget-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->removeExpiredService:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mNetwork:Landroid/net/Network;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 197
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->mInterfaceIndex:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->resolveInstanceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 199
    iget-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 200
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
