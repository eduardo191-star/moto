.class public final Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
.super Ljava/lang/Object;
.source "UpdateHealthConnectRestoreStatusRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;,
        Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$RestoreStatus;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist RESTORE_STATUS_ERROR_MISSING_COMPONENT:I = 0x5

.field public static final blacklist RESTORE_STATUS_ERROR_NO_CONNECTIVITY:I = 0x6

.field public static final blacklist RESTORE_STATUS_ERROR_NO_LOCK_SCREEN:I = 0x4

.field public static final blacklist RESTORE_STATUS_ERROR_UNKNOWN:I = 0x3

.field public static final blacklist RESTORE_STATUS_STARTED:I = 0x1

.field public static final blacklist RESTORE_STATUS_SUCCESS:I = 0x2

.field public static final blacklist RESTORE_STATUS_UNKNOWN:I


# instance fields
.field private final blacklist mStatusCode:I

.field private final blacklist mStatusMessage:Ljava/lang/String;

.field private final blacklist mStatusTitle:Ljava/lang/String;

.field private final blacklist mTimestampInEpochMillis:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 196
    new-instance v0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$1;

    invoke-direct {v0}, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$1;-><init>()V

    sput-object v0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;J)V
    .registers 6
    .param p1, "statusCode"    # I
    .param p2, "statusTitle"    # Ljava/lang/String;
    .param p3, "statusMessage"    # Ljava/lang/String;
    .param p4, "timestampInEpochMillis"    # J

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput p1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    .line 136
    iput-object p2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 137
    iput-object p3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 138
    iput-wide p4, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    .line 139
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;JLandroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;-><init>(ILjava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    .line 191
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 193
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    .line 194
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 211
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 246
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 247
    :cond_4
    instance-of v1, p1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 248
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;

    .line 249
    .local v1, "that":Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
    iget v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    iget v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    if-ne v3, v4, :cond_30

    iget-wide v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    iget-wide v5, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_30

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    .line 251
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    .line 252
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_31

    :cond_30
    move v0, v2

    .line 249
    :goto_31
    return v0
.end method

.method public blacklist getStatusCode()I
    .registers 2

    .line 224
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    return v0
.end method

.method public blacklist getStatusMessage()Ljava/lang/String;
    .registers 2

    .line 236
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getStatusTitle()Ljava/lang/String;
    .registers 2

    .line 230
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTimestampInEpochMillis()J
    .registers 3

    .line 241
    iget-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 257
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    iget-wide v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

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

    .line 216
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mStatusMessage:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 219
    iget-wide v0, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->mTimestampInEpochMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 220
    return-void
.end method
