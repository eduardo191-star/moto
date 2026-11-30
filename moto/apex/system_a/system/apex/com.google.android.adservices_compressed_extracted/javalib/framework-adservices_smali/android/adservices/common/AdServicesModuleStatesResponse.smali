.class public final Landroid/adservices/common/AdServicesModuleStatesResponse;
.super Ljava/lang/Object;
.source "AdServicesModuleStatesResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/adservices/common/AdServicesModuleStatesResponse;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mErrorMessage:Ljava/lang/String;

.field private final blacklist mModuleStates:Landroid/util/SparseIntArray;

.field private final blacklist mStatusCode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 81
    new-instance v0, Landroid/adservices/common/AdServicesModuleStatesResponse$1;

    invoke-direct {v0}, Landroid/adservices/common/AdServicesModuleStatesResponse$1;-><init>()V

    sput-object v0, Landroid/adservices/common/AdServicesModuleStatesResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Landroid/util/SparseIntArray;)V
    .registers 4
    .param p1, "statusCode"    # I
    .param p2, "errorMessage"    # Ljava/lang/String;
    .param p3, "moduleStates"    # Landroid/util/SparseIntArray;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mStatusCode:I

    .line 55
    iput-object p2, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mErrorMessage:Ljava/lang/String;

    .line 56
    iput-object p3, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    .line 57
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Landroid/util/SparseIntArray;Landroid/adservices/common/AdServicesModuleStatesResponse-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/adservices/common/AdServicesModuleStatesResponse;-><init>(ILjava/lang/String;Landroid/util/SparseIntArray;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 7
    .param p1, "in"    # Landroid/os/Parcel;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mStatusCode:I

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mErrorMessage:Ljava/lang/String;

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 63
    .local v0, "moduleStatesSize":I
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1, v0}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    .line 64
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1b
    if-ge v1, v0, :cond_2d

    .line 65
    iget-object v2, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 64
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 67
    .end local v1    # "i":I
    :cond_2d
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/adservices/common/AdServicesModuleStatesResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/adservices/common/AdServicesModuleStatesResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getModuleStates()Landroid/util/SparseIntArray;
    .registers 2

    .line 77
    iget-object v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method blacklist getStatusCode()I
    .registers 2

    .line 72
    iget v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mStatusCode:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EnableAdServicesResponse{mStatusCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mStatusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mErrorMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mModuleStates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 103
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    iget v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mStatusCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    iget-object v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mErrorMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    .line 108
    .local v0, "size":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_17
    if-ge v1, v0, :cond_2e

    .line 110
    iget-object v2, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    iget-object v2, p0, Landroid/adservices/common/AdServicesModuleStatesResponse;->mModuleStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 113
    .end local v1    # "i":I
    :cond_2e
    return-void
.end method
