.class public Landroid/health/connect/aidl/ReadRecordsResponseParcel;
.super Ljava/lang/Object;
.source "ReadRecordsResponseParcel.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/health/connect/internal/PackageNameMasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Landroid/health/connect/internal/PackageNameMasker<",
        "Landroid/health/connect/aidl/ReadRecordsResponseParcel;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/ReadRecordsResponseParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mPageToken:J

.field private final blacklist mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsResponseParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/ReadRecordsResponseParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/aidl/RecordsParcel;J)V
    .registers 4
    .param p1, "recordsParcel"    # Landroid/health/connect/aidl/RecordsParcel;
    .param p2, "pageToken"    # J

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;

    .line 42
    iput-wide p2, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mPageToken:J

    .line 43
    return-void
.end method

.method protected constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const-class v0, Landroid/health/connect/aidl/RecordsParcel;

    .line 47
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/aidl/RecordsParcel;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/aidl/RecordsParcel;

    iput-object v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mPageToken:J

    .line 49
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 75
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getPageToken()J
    .registers 3

    .line 57
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mPageToken:J

    return-wide v0
.end method

.method public blacklist getRecordsParcel()Landroid/health/connect/aidl/RecordsParcel;
    .registers 2

    .line 53
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;

    return-object v0
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsResponseParcel;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/aidl/ReadRecordsResponseParcel;"
        }
    .end annotation

    .line 87
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    iget-object v1, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;

    invoke-virtual {v1, p1}, Landroid/health/connect/aidl/RecordsParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/RecordsParcel;

    move-result-object v1

    iget-wide v2, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mPageToken:J

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;-><init>(Landroid/health/connect/aidl/RecordsParcel;J)V

    return-object v0
.end method

.method public bridge synthetic blacklist toMasked(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 32
    invoke-virtual {p0, p1}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 80
    iget-object v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mRecordsParcel:Landroid/health/connect/aidl/RecordsParcel;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 81
    iget-wide v0, p0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->mPageToken:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 82
    return-void
.end method
