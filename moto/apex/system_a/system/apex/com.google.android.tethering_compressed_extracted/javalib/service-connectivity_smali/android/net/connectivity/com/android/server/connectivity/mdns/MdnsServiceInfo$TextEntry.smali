.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
.super Ljava/lang/Object;
.source "MdnsServiceInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextEntry"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;",
            ">;"
        }
    .end annotation
.end field

.field public static final VALUE_NONE:[B


# instance fields
.field private final key:Ljava/lang/String;

.field private final value:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 357
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry$1;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 412
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    .line 413
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    .line 406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 407
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    .line 408
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    if-ne p2, p1, :cond_a

    goto :goto_10

    :cond_a
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    :goto_10
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    return-void
.end method

.method public static fromBytes([B)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
    .registers 6

    const/16 v0, 0x3d

    .line 382
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/ByteUtils;->indexOf([BB)I

    move-result v0

    if-gez v0, :cond_19

    .line 391
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    new-instance v1, Ljava/lang/String;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->-$$Nest$sfgetUS_ASCII()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Ljava/lang/String;[B)V

    return-object v0

    :cond_19
    if-nez v0, :cond_1d

    const/4 p0, 0x0

    return-object p0

    .line 395
    :cond_1d
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    new-instance v2, Ljava/lang/String;

    .line 396
    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->-$$Nest$sfgetUS_ASCII()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    add-int/lit8 v0, v0, 0x1

    array-length v3, p0

    .line 397
    invoke-static {p0, v0, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-direct {v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Ljava/lang/String;[B)V

    return-object v1
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 450
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 453
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    .line 455
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getKey()Ljava/lang/String;
    .registers 1

    .line 417
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()[B
    .registers 2

    .line 421
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 460
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 434
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    if-eq p0, v0, :cond_11

    array-length p0, p0

    if-nez p0, :cond_13

    :cond_11
    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public toBytes()[B
    .registers 5

    .line 426
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->-$$Nest$sfgetUS_ASCII()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 427
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    if-ne p0, v1, :cond_11

    return-object v0

    :cond_11
    const/4 v1, 0x1

    .line 430
    new-array v1, v1, [B

    const/16 v2, 0x3d

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    filled-new-array {v0, v1, p0}, [[B

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ByteUtils;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 440
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->VALUE_NONE:[B

    .line 443
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    if-ne v0, v1, :cond_9

    return-object v2

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->-$$Nest$sfgetUTF_8()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 470
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->key:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 471
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->value:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    return-void
.end method
