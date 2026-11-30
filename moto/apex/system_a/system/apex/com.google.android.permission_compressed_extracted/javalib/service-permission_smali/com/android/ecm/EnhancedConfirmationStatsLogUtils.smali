.class public Lcom/android/ecm/EnhancedConfirmationStatsLogUtils;
.super Ljava/lang/Object;
.source "EnhancedConfirmationStatsLogUtils.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "EnhancedConfirmationStatsLogUtils"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static logRestrictionCleared(I)V
    .registers 4

    .line 37
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->enhancedConfirmationModeApisEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_25

    .line 40
    :cond_d
    sget-object v0, Lcom/android/ecm/EnhancedConfirmationStatsLogUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ENHANCED_CONFIRMATION_RESTRICTION_CLEARED: uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x33c

    .line 42
    invoke-static {v0, p0}, Lcom/android/permission/jarjar/com/android/permissioncontroller/PermissionControllerStatsLog;->write(II)V

    :cond_25
    :goto_25
    return-void
.end method
