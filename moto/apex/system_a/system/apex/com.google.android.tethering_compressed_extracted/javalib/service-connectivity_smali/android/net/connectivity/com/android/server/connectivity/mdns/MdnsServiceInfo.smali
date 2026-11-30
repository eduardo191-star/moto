.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
.super Ljava/lang/Object;
.source "MdnsServiceInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final US_ASCII:Ljava/nio/charset/Charset;

.field private static final UTF_8:Ljava/nio/charset/Charset;


# instance fields
.field private final attributes:Ljava/util/Map;

.field private final expirationTime:Ljava/time/Instant;

.field private final hostName:[Ljava/lang/String;

.field private final interfaceIndex:I

.field private final ipv4Addresses:Ljava/util/List;

.field private final ipv6Addresses:Ljava/util/List;

.field private final mCreationCapabilitiesBits:J

.field private final network:Landroid/net/Network;

.field private final port:I

.field private final serviceInstanceName:Ljava/lang/String;

.field private final serviceType:[Ljava/lang/String;

.field private final subtypes:Ljava/util/List;

.field final textEntries:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$sfgetUS_ASCII()Ljava/nio/charset/Charset;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->US_ASCII:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUTF_8()Ljava/nio/charset/Charset;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->UTF_8:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 44
    const-string v0, "us-ascii"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->US_ASCII:Ljava/nio/charset/Charset;

    .line 45
    const-string v0, "utf-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->UTF_8:Ljava/nio/charset/Charset;

    .line 48
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$1;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;ILandroid/net/Network;Ljava/time/Instant;J)V
    .registers 14

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceInstanceName:Ljava/lang/String;

    .line 145
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceType:[Ljava/lang/String;

    .line 146
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->subtypes:Ljava/util/List;

    if-eqz p3, :cond_13

    .line 148
    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 150
    :cond_13
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->hostName:[Ljava/lang/String;

    .line 151
    iput p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->port:I

    .line 152
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv4Addresses:Ljava/util/List;

    .line 153
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv6Addresses:Ljava/util/List;

    if-nez p8, :cond_2a

    .line 155
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_2f

    .line 156
    :cond_2a
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_2f
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->textEntries:Ljava/util/List;

    .line 159
    new-instance p2, Ljava/util/TreeMap;

    sget-object p3, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {p2, p3}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 160
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_54

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    .line 165
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->getKey()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->getValue()[B

    move-result-object p3

    invoke-interface {p2, p4, p3}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3c

    .line 167
    :cond_54
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->attributes:Ljava/util/Map;

    .line 168
    iput p9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->interfaceIndex:I

    .line 169
    iput-object p10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->network:Landroid/net/Network;

    .line 170
    invoke-virtual {p11}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->expirationTime:Ljava/time/Instant;

    .line 171
    iput-wide p12, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->mCreationCapabilitiesBits:J

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getAttributeAsBytes(Ljava/lang/String;)[B
    .registers 2

    .line 298
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->attributes:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getAttributes()Ljava/util/Map;
    .registers 6

    .line 303
    new-instance v0, Ljava/util/TreeMap;

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 304
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->attributes:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 305
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 306
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v2, :cond_2d

    const/4 v2, 0x0

    goto :goto_35

    :cond_2d
    new-instance v3, Ljava/lang/String;

    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v3

    :goto_35
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 308
    :cond_39
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public getCreationCapabilitiesBits()J
    .registers 3

    .line 275
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->mCreationCapabilitiesBits:J

    return-wide v0
.end method

.method public getExpirationTime()Ljava/time/Instant;
    .registers 1

    .line 265
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->expirationTime:Ljava/time/Instant;

    return-object p0
.end method

.method public getHostName()[Ljava/lang/String;
    .registers 1

    .line 196
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->hostName:[Ljava/lang/String;

    return-object p0
.end method

.method public getInterfaceIndex()I
    .registers 1

    .line 246
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->interfaceIndex:I

    return p0
.end method

.method public getIpv4Addresses()Ljava/util/List;
    .registers 1

    .line 207
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv4Addresses:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getIpv6Addresses()Ljava/util/List;
    .registers 1

    .line 226
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv6Addresses:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 254
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->network:Landroid/net/Network;

    return-object p0
.end method

.method public getPort()I
    .registers 1

    .line 201
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->port:I

    return p0
.end method

.method public getServiceInstanceName()Ljava/lang/String;
    .registers 1

    .line 176
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceInstanceName:Ljava/lang/String;

    return-object p0
.end method

.method public getServiceType()[Ljava/lang/String;
    .registers 1

    .line 181
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceType:[Ljava/lang/String;

    return-object p0
.end method

.method public getSubtypes()Ljava/util/List;
    .registers 2

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->subtypes:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceInstanceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceType:[Ljava/lang/String;

    .line 335
    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subtypes: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->subtypes:Ljava/util/List;

    .line 336
    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ip: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv4Addresses:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ipv6: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv6Addresses:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", port: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", interfaceIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->interfaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", network: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->network:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", textEntries: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->textEntries:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", expirationTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->expirationTime:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", capabilities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->mCreationCapabilitiesBits:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 318
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceInstanceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 319
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->serviceType:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 320
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->subtypes:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 321
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->hostName:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 322
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->port:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 323
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv4Addresses:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 324
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->ipv6Addresses:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 325
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->textEntries:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 326
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->interfaceIndex:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 327
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->network:Landroid/net/Network;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 328
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->expirationTime:Ljava/time/Instant;

    invoke-virtual {p2}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 329
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->mCreationCapabilitiesBits:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method
