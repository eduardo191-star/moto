.class public final Landroid/ranging/raw/RawDtTagRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "RawDtTagRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mTagDevice:Landroid/ranging/raw/RawRangingDevice;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/raw/RawDtTagRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawDtTagRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawDtTagRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 41
    const-class v0, Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/raw/RawRangingDevice;

    iput-object p1, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawDtTagRangingConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/raw/RawDtTagRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDtTag()Landroid/ranging/raw/RawRangingDevice;
    .registers 1

    .line 50
    iget-object p0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 60
    iget-object p0, p0, Landroid/ranging/raw/RawDtTagRangingConfig;->mTagDevice:Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
