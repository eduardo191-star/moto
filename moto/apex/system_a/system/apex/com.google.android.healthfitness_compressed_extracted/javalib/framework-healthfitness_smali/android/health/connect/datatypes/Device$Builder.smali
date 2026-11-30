.class public final Landroid/health/connect/datatypes/Device$Builder;
.super Ljava/lang/Object;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/Device;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDisplayName:Ljava/lang/String;

.field private blacklist mManufacturer:Ljava/lang/String;

.field private blacklist mModel:Ljava/lang/String;

.field private blacklist mType:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/Device$Builder;->mType:I

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/Device;
    .registers 9

    .line 89
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 90
    new-instance v1, Landroid/health/connect/datatypes/Device;

    iget-object v2, p0, Landroid/health/connect/datatypes/Device$Builder;->mManufacturer:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/datatypes/Device$Builder;->mModel:Ljava/lang/String;

    iget v4, p0, Landroid/health/connect/datatypes/Device$Builder;->mType:I

    iget-object v5, p0, Landroid/health/connect/datatypes/Device$Builder;->mDisplayName:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/datatypes/Device;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/health/connect/datatypes/Device-IA;)V

    return-object v1

    .line 92
    :cond_15
    new-instance v2, Landroid/health/connect/datatypes/Device;

    iget-object v3, p0, Landroid/health/connect/datatypes/Device$Builder;->mManufacturer:Ljava/lang/String;

    iget-object v4, p0, Landroid/health/connect/datatypes/Device$Builder;->mModel:Ljava/lang/String;

    iget v5, p0, Landroid/health/connect/datatypes/Device$Builder;->mType:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/health/connect/datatypes/Device;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/health/connect/datatypes/Device-IA;)V

    return-object v2
.end method

.method public blacklist setDisplayName(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;
    .registers 2
    .param p1, "displayName"    # Ljava/lang/String;

    .line 82
    iput-object p1, p0, Landroid/health/connect/datatypes/Device$Builder;->mDisplayName:Ljava/lang/String;

    .line 83
    return-object p0
.end method

.method public whitelist setManufacturer(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;
    .registers 2
    .param p1, "manufacturer"    # Ljava/lang/String;

    .line 60
    iput-object p1, p0, Landroid/health/connect/datatypes/Device$Builder;->mManufacturer:Ljava/lang/String;

    .line 61
    return-object p0
.end method

.method public whitelist setModel(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;
    .registers 2
    .param p1, "model"    # Ljava/lang/String;

    .line 67
    iput-object p1, p0, Landroid/health/connect/datatypes/Device$Builder;->mModel:Ljava/lang/String;

    .line 68
    return-object p0
.end method

.method public whitelist setType(I)Landroid/health/connect/datatypes/Device$Builder;
    .registers 2
    .param p1, "type"    # I

    .line 74
    iput p1, p0, Landroid/health/connect/datatypes/Device$Builder;->mType:I

    .line 75
    return-object p0
.end method
