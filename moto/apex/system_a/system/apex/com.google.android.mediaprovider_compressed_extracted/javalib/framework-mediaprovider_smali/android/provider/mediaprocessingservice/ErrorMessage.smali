.class public final Landroid/provider/mediaprocessingservice/ErrorMessage;
.super Ljava/lang/Throwable;
.source "ErrorMessage.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/ErrorMessage$ErrorCode;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/provider/mediaprocessingservice/ErrorMessage;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mErrorCode:I

.field private final blacklist mErrorMessage:Ljava/lang/String;

.field private final blacklist mRetryable:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 116
    new-instance v0, Landroid/provider/mediaprocessingservice/ErrorMessage$1;

    invoke-direct {v0}, Landroid/provider/mediaprocessingservice/ErrorMessage$1;-><init>()V

    sput-object v0, Landroid/provider/mediaprocessingservice/ErrorMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(ILjava/lang/String;Z)V
    .registers 4
    .param p1, "errorCode"    # I
    .param p2, "errorMessage"    # Ljava/lang/String;
    .param p3, "isRetryable"    # Z

    .line 82
    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    .line 83
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iput p1, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorCode:I

    .line 86
    iput-object p2, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorMessage:Ljava/lang/String;

    .line 87
    iput-boolean p3, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mRetryable:Z

    .line 88
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 90
    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 92
    .local v0, "errorCode":I
    iput v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorCode:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorMessage:Ljava/lang/String;

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    iput-boolean v1, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mRetryable:Z

    .line 95
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/ErrorMessage-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/ErrorMessage;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 133
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getErrorCode()I
    .registers 2

    .line 100
    iget v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorCode:I

    return v0
.end method

.method public whitelist test-api getMessage()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isRetryable()Z
    .registers 2

    .line 112
    iget-boolean v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mRetryable:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 142
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 145
    iget-boolean v0, p0, Landroid/provider/mediaprocessingservice/ErrorMessage;->mRetryable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 146
    return-void
.end method
