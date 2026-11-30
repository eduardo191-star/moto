.class public final Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;
.super Ljava/lang/Object;
.source "UpdateBackupAndRestoreSettingsRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAccountName:Ljava/lang/String;

.field private blacklist mBackupSettingsLabel:Ljava/lang/String;

.field private blacklist mEnabledWithUserConsent:I

.field private blacklist mTurnOnBackupsInvitationText:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mEnabledWithUserConsent:I

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
    .registers 7

    .line 150
    new-instance v0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;

    iget-object v1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mBackupSettingsLabel:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mAccountName:Ljava/lang/String;

    iget v4, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mEnabledWithUserConsent:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest-IA;)V

    return-object v0
.end method

.method public blacklist setAccountName(Ljava/lang/String;)Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;
    .registers 2
    .param p1, "accountName"    # Ljava/lang/String;

    .line 133
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mAccountName:Ljava/lang/String;

    .line 134
    return-object p0
.end method

.method public blacklist setBackupSettingsLabel(Ljava/lang/String;)Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;
    .registers 2
    .param p1, "backupSettingsLabel"    # Ljava/lang/String;

    .line 110
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mBackupSettingsLabel:Ljava/lang/String;

    .line 111
    return-object p0
.end method

.method public blacklist setBackupsEnabledState(I)Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;
    .registers 2
    .param p1, "backupsEnabledState"    # I

    .line 144
    iput p1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mEnabledWithUserConsent:I

    .line 145
    return-object p0
.end method

.method public blacklist setTurnOnBackupsInvitationText(Ljava/lang/String;)Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;
    .registers 2
    .param p1, "turnOnBackupsInvitationText"    # Ljava/lang/String;

    .line 123
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest$Builder;->mTurnOnBackupsInvitationText:Ljava/lang/String;

    .line 124
    return-object p0
.end method
