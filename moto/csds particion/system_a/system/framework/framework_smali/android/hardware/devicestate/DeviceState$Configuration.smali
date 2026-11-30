.class public final Landroid/hardware/devicestate/DeviceState$Configuration;
.super Ljava/lang/Object;
.source "DeviceState.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/devicestate/DeviceState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Configuration"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/devicestate/DeviceState$Configuration$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/hardware/devicestate/DeviceState$Configuration;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mIdentifier:I

.field private final blacklist mName:Ljava/lang/String;

.field private final blacklist mPhysicalProperties:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSystemProperties:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPhysicalProperties(Landroid/hardware/devicestate/DeviceState$Configuration;)Landroid/util/ArraySet;
    .registers 1

    iget-object p0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSystemProperties(Landroid/hardware/devicestate/DeviceState$Configuration;)Landroid/util/ArraySet;
    .registers 1

    iget-object p0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 407
    new-instance v0, Landroid/hardware/devicestate/DeviceState$Configuration$1;

    invoke-direct {v0}, Landroid/hardware/devicestate/DeviceState$Configuration$1;-><init>()V

    sput-object v0, Landroid/hardware/devicestate/DeviceState$Configuration;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Landroid/util/ArraySet;Landroid/util/ArraySet;)V
    .registers 5
    .param p1, "identifier"    # I
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 337
    .local p3, "systemProperties":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    .local p4, "physicalProperties":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 338
    iput p1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    .line 339
    iput-object p2, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    .line 340
    iput-object p3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    .line 341
    iput-object p4, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    .line 342
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Landroid/util/ArraySet;Landroid/util/ArraySet;Landroid/hardware/devicestate/DeviceState$Configuration-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/hardware/devicestate/DeviceState$Configuration;-><init>(ILjava/lang/String;Landroid/util/ArraySet;Landroid/util/ArraySet;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 395
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 379
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 380
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_3c

    .line 381
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/hardware/devicestate/DeviceState$Configuration;

    .line 382
    .local v2, "that":Landroid/hardware/devicestate/DeviceState$Configuration;
    iget v3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    iget v4, v2, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    if-ne v3, v4, :cond_3a

    iget-object v3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    iget-object v4, v2, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    .line 383
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    iget-object v4, v2, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    .line 384
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    iget-object v4, v2, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    .line 385
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    goto :goto_3b

    :cond_3a
    move v0, v1

    .line 382
    :goto_3b
    return v0

    .line 380
    .end local v2    # "that":Landroid/hardware/devicestate/DeviceState$Configuration;
    :cond_3c
    :goto_3c
    return v1
.end method

.method public blacklist getIdentifier()I
    .registers 2

    .line 346
    iget v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    return v0
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 2

    .line 352
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPhysicalProperties()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 364
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    return-object v0
.end method

.method public blacklist getSystemProperties()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 358
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 390
    iget v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    iget-object v2, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    iget-object v3, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceState{identifier="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", app_accessible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    .line 371
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cancel_when_requester_not_on_top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    .line 373
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 369
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 400
    iget v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mIdentifier:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 401
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString8(Ljava/lang/String;)V

    .line 402
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mSystemProperties:Landroid/util/ArraySet;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeArraySet(Landroid/util/ArraySet;)V

    .line 403
    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration;->mPhysicalProperties:Landroid/util/ArraySet;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeArraySet(Landroid/util/ArraySet;)V

    .line 404
    return-void
.end method
