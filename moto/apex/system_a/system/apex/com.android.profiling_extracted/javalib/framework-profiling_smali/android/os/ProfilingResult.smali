.class public final Landroid/os/ProfilingResult;
.super Ljava/lang/Object;
.source "ProfilingResult.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/ProfilingResult$ErrorCode;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/os/ProfilingResult;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist ERROR_FAILED_EXECUTING:I = 0x4

.field public static final whitelist ERROR_FAILED_INVALID_REQUEST:I = 0x7

.field public static final whitelist ERROR_FAILED_NO_DISK_SPACE:I = 0x6

.field public static final whitelist ERROR_FAILED_POST_PROCESSING:I = 0x5

.field public static final whitelist ERROR_FAILED_PROFILING_IN_PROGRESS:I = 0x3

.field public static final whitelist ERROR_FAILED_RATE_LIMIT_PROCESS:I = 0x2

.field public static final whitelist ERROR_FAILED_RATE_LIMIT_SYSTEM:I = 0x1

.field public static final whitelist ERROR_NONE:I = 0x0

.field public static final whitelist ERROR_UNKNOWN:I = 0x8


# instance fields
.field final blacklist mErrorCode:I

.field final blacklist mErrorMessage:Ljava/lang/String;

.field final blacklist mResultFilePath:Ljava/lang/String;

.field final blacklist mTag:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 115
    new-instance v0, Landroid/os/ProfilingResult$1;

    invoke-direct {v0}, Landroid/os/ProfilingResult$1;-><init>()V

    sput-object v0, Landroid/os/ProfilingResult;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "errorCode"    # I
    .param p2, "resultFilePath"    # Ljava/lang/String;
    .param p3, "tag"    # Ljava/lang/String;
    .param p4, "errorMessage"    # Ljava/lang/String;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput p1, p0, Landroid/os/ProfilingResult;->mErrorCode:I

    .line 90
    iput-object p2, p0, Landroid/os/ProfilingResult;->mResultFilePath:Ljava/lang/String;

    .line 91
    iput-object p3, p0, Landroid/os/ProfilingResult;->mTag:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Landroid/os/ProfilingResult;->mErrorMessage:Ljava/lang/String;

    .line 93
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/ProfilingResult;->mErrorCode:I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/os/ProfilingResult;->mResultFilePath:Ljava/lang/String;

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/os/ProfilingResult;->mTag:Ljava/lang/String;

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/os/ProfilingResult;->mErrorMessage:Ljava/lang/String;

    .line 100
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/os/ProfilingResult-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/os/ProfilingResult;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 112
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getErrorCode()I
    .registers 2

    .line 132
    iget v0, p0, Landroid/os/ProfilingResult;->mErrorCode:I

    return v0
.end method

.method public whitelist getErrorMessage()Ljava/lang/String;
    .registers 2

    .line 155
    iget-object v0, p0, Landroid/os/ProfilingResult;->mErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getResultFilePath()Ljava/lang/String;
    .registers 2

    .line 141
    iget-object v0, p0, Landroid/os/ProfilingResult;->mResultFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getTag()Ljava/lang/String;
    .registers 2

    .line 148
    iget-object v0, p0, Landroid/os/ProfilingResult;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 104
    iget v0, p0, Landroid/os/ProfilingResult;->mErrorCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    iget-object v0, p0, Landroid/os/ProfilingResult;->mResultFilePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Landroid/os/ProfilingResult;->mTag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Landroid/os/ProfilingResult;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    return-void
.end method
