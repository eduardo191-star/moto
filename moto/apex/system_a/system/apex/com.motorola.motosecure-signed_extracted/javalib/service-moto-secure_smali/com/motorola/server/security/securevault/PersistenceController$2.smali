.class Lcom/motorola/server/security/securevault/PersistenceController$2;
.super Landroid/util/SparseArray;
.source "PersistenceController.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 102
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 v0, 0x0

    .line 103
    const-string v1, "sv_share_tool"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 105
    const-string v1, "sv_usage_of_biometrics"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x2

    .line 107
    const-string v1, "sv_usage_of_credentials"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x4

    .line 109
    const-string v1, "sv_daily_transfer_app_count"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x5

    .line 111
    const-string v1, "sv_credential_reset_today"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-void
.end method
