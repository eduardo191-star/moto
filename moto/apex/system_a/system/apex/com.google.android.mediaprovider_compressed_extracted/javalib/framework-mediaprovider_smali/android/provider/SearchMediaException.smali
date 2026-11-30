.class public final Landroid/provider/SearchMediaException;
.super Ljava/lang/Throwable;
.source "SearchMediaException.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/SearchMediaException$ErrorCode;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/provider/SearchMediaException;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist ERROR_INVALID_ARGUMENTS:I = 0x1

.field public static final blacklist ERROR_IO:I = 0x2

.field public static final blacklist ERROR_SECURITY:I = 0x3

.field public static final blacklist ERROR_UNKNOWN:I


# instance fields
.field private final blacklist mErrorCode:I

.field private final blacklist mErrorMessage:Ljava/lang/String;

.field private final blacklist mRetryable:Z

.field private final blacklist mSearchId:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 108
    new-instance v0, Landroid/provider/SearchMediaException$1;

    invoke-direct {v0}, Landroid/provider/SearchMediaException$1;-><init>()V

    sput-object v0, Landroid/provider/SearchMediaException;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 87
    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/SearchMediaException;->mSearchId:Ljava/lang/String;

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/SearchMediaException;->mErrorMessage:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/provider/SearchMediaException;->mErrorCode:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    iput-boolean v0, p0, Landroid/provider/SearchMediaException;->mRetryable:Z

    .line 92
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/SearchMediaException-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/SearchMediaException;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 5
    .param p1, "searchId"    # Ljava/lang/String;
    .param p2, "errorMessage"    # Ljava/lang/String;
    .param p3, "errorCode"    # I
    .param p4, "retryable"    # Z

    .line 79
    invoke-direct {p0, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 80
    iput-object p1, p0, Landroid/provider/SearchMediaException;->mSearchId:Ljava/lang/String;

    .line 81
    iput-object p2, p0, Landroid/provider/SearchMediaException;->mErrorMessage:Ljava/lang/String;

    .line 82
    iput p3, p0, Landroid/provider/SearchMediaException;->mErrorCode:I

    .line 83
    iput-boolean p4, p0, Landroid/provider/SearchMediaException;->mRetryable:Z

    .line 84
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 104
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getErrorCode()I
    .registers 2

    .line 128
    iget v0, p0, Landroid/provider/SearchMediaException;->mErrorCode:I

    return v0
.end method

.method public blacklist getErrorMessage()Ljava/lang/String;
    .registers 2

    .line 138
    iget-object v0, p0, Landroid/provider/SearchMediaException;->mErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSearchId()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Landroid/provider/SearchMediaException;->mSearchId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isRetryable()Z
    .registers 2

    .line 133
    iget-boolean v0, p0, Landroid/provider/SearchMediaException;->mRetryable:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 96
    iget-object v0, p0, Landroid/provider/SearchMediaException;->mSearchId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Landroid/provider/SearchMediaException;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 98
    iget v0, p0, Landroid/provider/SearchMediaException;->mErrorCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    iget-boolean v0, p0, Landroid/provider/SearchMediaException;->mRetryable:Z

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 100
    return-void
.end method
