.class public final Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;
.super Ljava/lang/Object;
.source "UpdateHealthConnectRestoreStatusRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mStatusCode:I

.field private blacklist mStatusMessage:Ljava/lang/String;

.field private blacklist mStatusTitle:Ljava/lang/String;

.field private final blacklist mTimestampInEpochMillis:J


# direct methods
.method public constructor blacklist <init>(IJ)V
    .registers 4
    .param p1, "statusCode"    # I
    .param p2, "timestampInEpochMillis"    # J

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    iput p1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusCode:I

    .line 157
    iput-wide p2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mTimestampInEpochMillis:J

    .line 158
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
    .registers 8

    .line 184
    new-instance v0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;

    iget v1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusCode:I

    iget-object v2, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusTitle:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusMessage:Ljava/lang/String;

    iget-wide v4, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mTimestampInEpochMillis:J

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;-><init>(ILjava/lang/String;Ljava/lang/String;JLandroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest-IA;)V

    return-object v0
.end method

.method public blacklist setStatusMessage(Ljava/lang/String;)Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;
    .registers 2
    .param p1, "statusMessage"    # Ljava/lang/String;

    .line 178
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusMessage:Ljava/lang/String;

    .line 179
    return-object p0
.end method

.method public blacklist setStatusTitle(Ljava/lang/String;)Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;
    .registers 2
    .param p1, "statusTitle"    # Ljava/lang/String;

    .line 167
    iput-object p1, p0, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest$Builder;->mStatusTitle:Ljava/lang/String;

    .line 168
    return-object p0
.end method
