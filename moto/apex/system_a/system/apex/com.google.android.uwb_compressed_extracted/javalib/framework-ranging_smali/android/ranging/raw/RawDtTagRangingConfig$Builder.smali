.class public final Landroid/ranging/raw/RawDtTagRangingConfig$Builder;
.super Ljava/lang/Object;
.source "RawDtTagRangingConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/raw/RawDtTagRangingConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mTagDevice:Landroid/ranging/raw/RawRangingDevice;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTagDevice(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;)Landroid/ranging/raw/RawRangingDevice;
    .registers 1

    iget-object p0, p0, Landroid/ranging/raw/RawDtTagRangingConfig$Builder;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/ranging/raw/RawRangingDevice;)V
    .registers 4
    .param p1, "tagDevice"    # Landroid/ranging/raw/RawRangingDevice;

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    const-string v0, "tagDevice cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 92
    invoke-virtual {p1}, Landroid/ranging/raw/RawRangingDevice;->getDlTdoaRangingParams()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 95
    iput-object p1, p0, Landroid/ranging/raw/RawDtTagRangingConfig$Builder;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    .line 96
    return-void

    .line 93
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tag device must have DL-TDOA parameters."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/raw/RawDtTagRangingConfig;
    .registers 3

    .line 105
    new-instance v0, Landroid/ranging/raw/RawDtTagRangingConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/raw/RawDtTagRangingConfig;-><init>(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;Landroid/ranging/raw/RawDtTagRangingConfig-IA;)V

    return-object v0
.end method
