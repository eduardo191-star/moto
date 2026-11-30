.class public Lcom/android/wifi/x/android/net/InterfaceConfiguration;
.super Ljava/lang/Object;
.source "InterfaceConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field private static final EMPTY_STRING_ARRAY:[Ljava/lang/String;


# instance fields
.field private mAddr:Landroid/net/LinkAddress;

.field private mFlags:Ljava/util/HashSet;

.field private mHwAddr:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFlags(Lcom/android/wifi/x/android/net/InterfaceConfiguration;)Ljava/util/HashSet;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAddr(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Landroid/net/LinkAddress;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHwAddr(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mHwAddr:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 39
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 164
    new-instance v0, Lcom/android/wifi/x/android/net/InterfaceConfiguration$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    return-void
.end method

.method private static validateFlag(Ljava/lang/String;)V
    .registers 2

    const/16 v0, 0x20

    .line 185
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_9

    return-void

    .line 186
    :cond_9
    const-string v0, "flag contains space: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getFlags()Ljava/lang/Iterable;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    return-object p0
.end method

.method public getHardwareAddress()Ljava/lang/String;
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mHwAddr:Ljava/lang/String;

    return-object p0
.end method

.method public getLinkAddress()Landroid/net/LinkAddress;
    .registers 1

    .line 103
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    return-object p0
.end method

.method public hasFlag(Ljava/lang/String;)Z
    .registers 2

    .line 60
    invoke-static {p1}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->validateFlag(Ljava/lang/String;)V

    .line 61
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isUp()Z
    .registers 2

    .line 140
    const-string v0, "up"

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->hasFlag(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setFlag(Ljava/lang/String;)V
    .registers 2

    .line 72
    invoke-static {p1}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->validateFlag(Ljava/lang/String;)V

    .line 73
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setHardwareAddress(Ljava/lang/String;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mHwAddr:Ljava/lang/String;

    return-void
.end method

.method public setInterfaceDown()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    const-string v1, "up"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 91
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    const-string v0, "down"

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setInterfaceUp()V
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    const-string v1, "down"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 82
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    const-string v0, "up"

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setLinkAddress(Landroid/net/LinkAddress;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mHwAddr="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    iget-object v1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mHwAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    const-string v1, " mAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    const-string v1, " mFlags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getFlags()Ljava/lang/Iterable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 150
    iget-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mHwAddr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    .line 152
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 153
    iget-object v0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mAddr:Landroid/net/LinkAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    goto :goto_17

    :cond_13
    const/4 p2, 0x0

    .line 155
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 157
    :goto_17
    iget-object p2, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    invoke-virtual {p2}, Ljava/util/HashSet;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 158
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->mFlags:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 159
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_26

    :cond_36
    return-void
.end method
