.class public final Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;
.super Ljava/lang/Object;
.source "UpdateHealthConnectBackupStatusRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest$Builder;,
        Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest$BackupStatus;
    }
.end annotation


# static fields
.field public static final blacklist BACKUP_STATUS_ERROR_MISSING_COMPONENT:I = 0x5

.field public static final blacklist BACKUP_STATUS_ERROR_NO_CONNECTIVITY:I = 0x6

.field public static final blacklist BACKUP_STATUS_ERROR_NO_LOCK_SCREEN:I = 0x4

.field public static final blacklist BACKUP_STATUS_ERROR_UNKNOWN:I = 0x3

.field public static final blacklist BACKUP_STATUS_STARTED:I = 0x1

.field public static final blacklist BACKUP_STATUS_SUCCESS:I = 0x2

.field public static final blacklist BACKUP_STATUS_UNKNOWN:I

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mStatusCode:I

.field private final blacklist mStatusMessage:Ljava/lang/String;

.field private final blacklist mStatusTitle:Ljava/lang/String;

.field private final blacklist mTimestampInEpochMillis:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 195
    new-instance v0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest$1;

    invoke-direct {v0}, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest$1;-><init>()V

    sput-object v0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;J)V
    .registers 6
    .param p1, "statusCode"    # I
    .param p2, "statusTitle"    # Ljava/lang/String;
    .param p3, "statusMessage"    # Ljava/lang/String;
    .param p4, "timestampInEpochMillis"    # J

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput p1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    .line 135
    iput-object p2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 136
    iput-object p3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 137
    iput-wide p4, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    .line 138
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;JLandroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;-><init>(ILjava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 191
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    .line 193
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 210
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 245
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 246
    :cond_4
    instance-of v1, p1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 247
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;

    .line 248
    .local v1, "that":Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;
    iget v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    iget v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    if-ne v3, v4, :cond_30

    iget-wide v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    iget-wide v5, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_30

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 250
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 251
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_31

    :cond_30
    move v0, v2

    .line 248
    :goto_31
    return v0
.end method

.method public blacklist getStatusCode()I
    .registers 2

    .line 223
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    return v0
.end method

.method public blacklist getStatusMessage()Ljava/lang/String;
    .registers 2

    .line 235
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getStatusTitle()Ljava/lang/String;
    .registers 2

    .line 229
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTimestampInEpochMillis()J
    .registers 3

    .line 240
    iget-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 256
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    iget-wide v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 215
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 216
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mStatusMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 218
    iget-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->mTimestampInEpochMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 219
    return-void
.end method
