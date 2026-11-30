.class public final Landroid/ranging/raw/RawDtTagRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "RawDtTagRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/raw/RawDtTagRangingConfig$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/raw/RawDtTagRangingConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mTagDevice:Landroid/ranging/raw/RawRangingDevice;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/raw/RawDtTagRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawDtTagRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawDtTagRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 40
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 41
    const-class v0, Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/raw/RawRangingDevice;

    iput-object v0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    .line 43
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawDtTagRangingConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/raw/RawDtTagRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/raw/RawDtTagRangingConfig$Builder;

    .line 36
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 37
    invoke-static {p1}, Landroid/ranging/raw/RawDtTagRangingConfig$Builder;->-$$Nest$fgetmTagDevice(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;)Landroid/ranging/raw/RawRangingDevice;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    .line 38
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;Landroid/ranging/raw/RawDtTagRangingConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/raw/RawDtTagRangingConfig;-><init>(Landroid/ranging/raw/RawDtTagRangingConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDtTag()Landroid/ranging/raw/RawRangingDevice;
    .registers 2

    .line 50
    iget-object v0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 60
    iget-object v0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 61
    return-void
.end method
