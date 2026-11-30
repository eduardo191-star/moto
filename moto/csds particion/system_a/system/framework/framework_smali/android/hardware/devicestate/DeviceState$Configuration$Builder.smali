.class public final Landroid/hardware/devicestate/DeviceState$Configuration$Builder;
.super Ljava/lang/Object;
.source "DeviceState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/devicestate/DeviceState$Configuration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mIdentifier:I

.field private final blacklist mName:Ljava/lang/String;

.field private blacklist mPhysicalProperties:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSystemProperties:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(ILjava/lang/String;)V
    .registers 4
    .param p1, "identifier"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 433
    nop

    .line 435
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mSystemProperties:Ljava/util/Set;

    .line 436
    nop

    .line 438
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mPhysicalProperties:Ljava/util/Set;

    .line 441
    iput p1, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mIdentifier:I

    .line 442
    iput-object p2, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mName:Ljava/lang/String;

    .line 443
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/hardware/devicestate/DeviceState$Configuration;
    .registers 8

    .line 467
    new-instance v6, Landroid/hardware/devicestate/DeviceState$Configuration;

    iget v1, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mIdentifier:I

    iget-object v2, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mName:Ljava/lang/String;

    new-instance v3, Landroid/util/ArraySet;

    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mSystemProperties:Ljava/util/Set;

    invoke-direct {v3, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    new-instance v4, Landroid/util/ArraySet;

    iget-object v0, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mPhysicalProperties:Ljava/util/Set;

    invoke-direct {v4, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/hardware/devicestate/DeviceState$Configuration;-><init>(ILjava/lang/String;Landroid/util/ArraySet;Landroid/util/ArraySet;Landroid/hardware/devicestate/DeviceState$Configuration-IA;)V

    return-object v6
.end method

.method public blacklist setPhysicalProperties(Ljava/util/Set;)Landroid/hardware/devicestate/DeviceState$Configuration$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/hardware/devicestate/DeviceState$Configuration$Builder;"
        }
    .end annotation

    .line 457
    .local p1, "physicalProperties":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mPhysicalProperties:Ljava/util/Set;

    .line 458
    return-object p0
.end method

.method public blacklist setSystemProperties(Ljava/util/Set;)Landroid/hardware/devicestate/DeviceState$Configuration$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/hardware/devicestate/DeviceState$Configuration$Builder;"
        }
    .end annotation

    .line 449
    .local p1, "systemProperties":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->mSystemProperties:Ljava/util/Set;

    .line 450
    return-object p0
.end method
