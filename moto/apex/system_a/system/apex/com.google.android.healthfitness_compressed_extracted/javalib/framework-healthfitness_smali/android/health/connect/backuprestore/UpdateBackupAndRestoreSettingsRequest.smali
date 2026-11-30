.class public final Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
.super Ljava/lang/Object;
.source "UpdateBackupAndRestoreSettingsRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;,
        Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$BackupsEnabledSetting;
    }
.end annotation


# static fields
.field public static final blacklist BACKUPS_ENABLED_FALSE:I = 0x2

.field public static final blacklist BACKUPS_ENABLED_TRUE:I = 0x1

.field public static final blacklist BACKUPS_ENABLED_UNSET:I

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAccountName:Ljava/lang/String;

.field private final blacklist mBackupSettingsLabel:Ljava/lang/String;

.field private final blacklist mEnabledWithUserConsent:I

.field private final blacklist mTurnOnBackupsInvitationText:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 165
    new-instance v0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$1;

    invoke-direct {v0}, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$1;-><init>()V

    sput-object v0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    .line 161
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    .line 162
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    .line 163
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .param p1, "backupSettingsLabel"    # Ljava/lang/String;
    .param p2, "turnOnBackupsInvitationText"    # Ljava/lang/String;
    .param p3, "accountName"    # Ljava/lang/String;
    .param p4, "enabledWithUserConsent"    # I

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    .line 91
    iput-object p2, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    .line 92
    iput-object p3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    .line 93
    iput p4, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    .line 94
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 180
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 219
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 220
    :cond_4
    instance-of v1, p1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 221
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;

    .line 222
    .local v1, "that":Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
    iget v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    iget v4, v1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    if-ne v3, v4, :cond_32

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    .line 223
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    .line 224
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    .line 225
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_33

    :cond_32
    move v0, v2

    .line 222
    :goto_33
    return v0
.end method

.method public blacklist getAccountName()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getBackupSettingsLabel()Ljava/lang/String;
    .registers 2

    .line 196
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getEnabledWithUserConsent()I
    .registers 2

    .line 214
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    return v0
.end method

.method public blacklist getTurnOnBackupsInvitationText()Ljava/lang/String;
    .registers 2

    .line 204
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 230
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    iget-object v1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    iget v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    .line 234
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 230
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 185
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mBackupSettingsLabel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 186
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 187
    iget-object v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mAccountName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 188
    iget v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->mEnabledWithUserConsent:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 189
    return-void
.end method
