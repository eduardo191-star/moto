.class public final Lcom/mediatek/internal/telephony/TrafficDescriptor;
.super Ljava/lang/Object;
.source "TrafficDescriptor.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/internal/telephony/TrafficDescriptor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist connectionCapabilities:Ljava/lang/String;

.field private blacklist dnn:Ljava/lang/String;

.field private blacklist domainDescriptors:Ljava/lang/String;

.field private blacklist ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

.field private blacklist osAppId:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 76
    new-instance v0, Lcom/mediatek/internal/telephony/TrafficDescriptor$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/TrafficDescriptor$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    .line 90
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/IpDescriptors;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    .line 94
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/TrafficDescriptor-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/TrafficDescriptor;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Lcom/mediatek/internal/telephony/IpDescriptors;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "osAppId"    # Ljava/lang/String;
    .param p2, "ipDescriptors"    # Lcom/mediatek/internal/telephony/IpDescriptors;
    .param p3, "domainDescriptors"    # Ljava/lang/String;
    .param p4, "dnn"    # Ljava/lang/String;
    .param p5, "connectionCapabilities"    # Ljava/lang/String;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    .line 69
    iput-object p2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    .line 70
    iput-object p3, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    .line 71
    iput-object p4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 72
    iput-object p5, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    .line 73
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 123
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 124
    return v0

    .line 126
    :cond_4
    const/4 v1, 0x1

    if-ne p0, p1, :cond_8

    .line 127
    return v1

    .line 129
    :cond_8
    instance-of v2, p1, Lcom/mediatek/internal/telephony/TrafficDescriptor;

    if-eqz v2, :cond_4f

    .line 130
    move-object v2, p1

    check-cast v2, Lcom/mediatek/internal/telephony/TrafficDescriptor;

    .line 131
    .local v2, "trafficDescriptor":Lcom/mediatek/internal/telephony/TrafficDescriptor;
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getOsAppId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 132
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getConnectionCapabilities()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 133
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/IpDescriptors;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 134
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getDnn()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 135
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/TrafficDescriptor;->getDomainDescriptors()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    move v0, v1

    goto :goto_4e

    :cond_4d
    nop

    .line 131
    :goto_4e
    return v0

    .line 138
    .end local v2    # "trafficDescriptor":Lcom/mediatek/internal/telephony/TrafficDescriptor;
    :cond_4f
    return v0
.end method

.method public blacklist getConnectionCapabilities()Ljava/lang/String;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getDnn()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getDomainDescriptors()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getIpDescriptors()Lcom/mediatek/internal/telephony/IpDescriptors;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    return-object v0
.end method

.method public blacklist getOsAppId()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 143
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist setConnectionCapabilities(Ljava/lang/String;)V
    .registers 2
    .param p1, "connectionCapabilities"    # Ljava/lang/String;

    .line 37
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    .line 38
    return-void
.end method

.method public blacklist setDnn(Ljava/lang/String;)V
    .registers 2
    .param p1, "dnn"    # Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 34
    return-void
.end method

.method public blacklist setDomainDescriptors(Ljava/lang/String;)V
    .registers 2
    .param p1, "domainDescriptors"    # Ljava/lang/String;

    .line 29
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public blacklist setIpDescriptors(Lcom/mediatek/internal/telephony/IpDescriptors;)V
    .registers 2
    .param p1, "ipDescriptors"    # Lcom/mediatek/internal/telephony/IpDescriptors;

    .line 25
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    .line 26
    return-void
.end method

.method public blacklist setOsAppId(Ljava/lang/String;)V
    .registers 2
    .param p1, "osAppId"    # Ljava/lang/String;

    .line 21
    iput-object p1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    .line 22
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TrafficDescriptor{osAppId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", ipDescriptors="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", domainDescriptors=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", dnn=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", connectionCapabilities=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "parcel"    # Landroid/os/Parcel;
    .param p2, "i"    # I

    .line 103
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->osAppId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->ipDescriptors:Lcom/mediatek/internal/telephony/IpDescriptors;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 105
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->domainDescriptors:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->dnn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/TrafficDescriptor;->connectionCapabilities:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    return-void
.end method
