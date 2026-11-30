.class public final Landroid/health/connect/backuprestore/BackupChange;
.super Ljava/lang/Object;
.source "BackupChange.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/backuprestore/BackupChange;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mChangeId:Ljava/lang/String;

.field private final blacklist mData:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 108
    new-instance v0, Landroid/health/connect/backuprestore/BackupChange$1;

    invoke-direct {v0}, Landroid/health/connect/backuprestore/BackupChange$1;-><init>()V

    sput-object v0, Landroid/health/connect/backuprestore/BackupChange;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    .line 104
    .local v0, "unused":B
    invoke-virtual {p1}, Landroid/os/Parcel;->readBlob()[B

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    .line 105
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/backuprestore/BackupChange-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/backuprestore/BackupChange;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;[B)V
    .registers 3
    .param p1, "changeId"    # Ljava/lang/String;
    .param p2, "data"    # [B

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    .line 83
    iput-object p2, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    .line 84
    return-void
.end method

.method public static whitelist ofDeletion(Ljava/lang/String;)Landroid/health/connect/backuprestore/BackupChange;
    .registers 3
    .param p0, "changeId"    # Ljava/lang/String;

    .line 58
    new-instance v0, Landroid/health/connect/backuprestore/BackupChange;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/health/connect/backuprestore/BackupChange;-><init>(Ljava/lang/String;[B)V

    return-object v0
.end method

.method public static whitelist ofUpsertion(Ljava/lang/String;[B)Landroid/health/connect/backuprestore/BackupChange;
    .registers 3
    .param p0, "changeId"    # Ljava/lang/String;
    .param p1, "data"    # [B

    .line 73
    new-instance v0, Landroid/health/connect/backuprestore/BackupChange;

    invoke-direct {v0, p0, p1}, Landroid/health/connect/backuprestore/BackupChange;-><init>(Ljava/lang/String;[B)V

    return-object v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 151
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 89
    if-eq p0, p1, :cond_20

    instance-of v0, p1, Landroid/health/connect/backuprestore/BackupChange;

    if-eqz v0, :cond_1e

    move-object v0, p1

    check-cast v0, Landroid/health/connect/backuprestore/BackupChange;

    .local v0, "that":Landroid/health/connect/backuprestore/BackupChange;
    iget-object v1, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    iget-object v2, v0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    .line 90
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    iget-object v2, v0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    .line 91
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_20

    .end local v0    # "that":Landroid/health/connect/backuprestore/BackupChange;
    :cond_1e
    const/4 v0, 0x0

    goto :goto_21

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 88
    :goto_21
    return v0
.end method

.method public whitelist getChangeId()Ljava/lang/String;
    .registers 2

    .line 126
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getData()[B
    .registers 2

    .line 146
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 96
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 97
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 98
    .end local v0    # "result":I
    .local v1, "result":I
    return v1
.end method

.method public whitelist isDeletion()Z
    .registers 2

    .line 134
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 156
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mChangeId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p0}, Landroid/health/connect/backuprestore/BackupChange;->isDeletion()Z

    move-result v0

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 158
    iget-object v0, p0, Landroid/health/connect/backuprestore/BackupChange;->mData:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBlob([B)V

    .line 159
    return-void
.end method
