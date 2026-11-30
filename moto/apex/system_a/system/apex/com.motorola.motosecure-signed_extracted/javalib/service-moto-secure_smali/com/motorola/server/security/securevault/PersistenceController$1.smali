.class Lcom/motorola/server/security/securevault/PersistenceController$1;
.super Landroid/util/SparseArray;
.source "PersistenceController.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 53
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 v0, 0x0

    .line 54
    const-string v1, "sv_custom_icon_id"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 56
    const-string v1, "sv_custom_label"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x2

    .line 58
    const-string v1, "sv_app_notification"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x3

    .line 60
    const-string v1, "sv_profile_screen_lock"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x4

    .line 62
    const-string v1, "sv_profile_lock_timeout"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x5

    .line 64
    const-string v1, "sv_stealth_mode_off"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x6

    .line 66
    const-string v1, "sv_usb_file_transfer_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x7

    .line 68
    const-string v1, "sv_block_apps_on_unsecure_networks"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x9

    .line 70
    const-string v1, "sv_fingerprint_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xc

    .line 72
    const-string v1, "sv_share_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xd

    .line 74
    const-string v1, "sv_hide_in_moto_secure"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xe

    .line 76
    const-string v1, "sv_face_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x11

    .line 78
    const-string v1, "sv_custom_ai_icon_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x12

    .line 80
    const-string v1, "sv_custom_ai_icon_uri"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x13

    .line 82
    const-string v1, "sv_has_ever_moved_an_app"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x14

    .line 84
    const-string v1, "sv_credential_reset_enabled"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x15

    .line 86
    const-string v1, "sv_credential_token"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x16

    .line 88
    const-string v1, "sv_credential_token_handle"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x17

    .line 90
    const-string v1, "sv_credential_reset_minimum_attempts"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x18

    .line 92
    const-string v1, "sv_package_to_move"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x19

    .line 94
    const-string v1, "sv_is_credential_reset"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1a

    .line 96
    const-string v1, "sv_moto_account_email"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1b

    .line 98
    const-string v1, "sv_already_accessed_app"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-void
.end method
