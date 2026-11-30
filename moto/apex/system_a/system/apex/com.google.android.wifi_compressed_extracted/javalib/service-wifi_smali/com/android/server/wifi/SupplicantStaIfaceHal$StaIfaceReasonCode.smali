.class public abstract Lcom/android/server/wifi/SupplicantStaIfaceHal$StaIfaceReasonCode;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHal.java"


# direct methods
.method public static toString(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_cc

    packed-switch p0, :pswitch_data_11e

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown StaIfaceReasonCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 315
    :pswitch_15
    const-string p0, "MESH_CHANNEL_SWITCH_UNSPECIFIED"

    return-object p0

    .line 313
    :pswitch_18
    const-string p0, "MESH_CHANNEL_SWITCH_REGULATORY_REQ"

    return-object p0

    .line 311
    :pswitch_1b
    const-string p0, "MAC_ADDRESS_ALREADY_EXISTS_IN_MBSS"

    return-object p0

    .line 309
    :pswitch_1e
    const-string p0, "MESH_PATH_ERROR_DEST_UNREACHABLE"

    return-object p0

    .line 307
    :pswitch_21
    const-string p0, "MESH_PATH_ERROR_NO_FORWARDING_INFO"

    return-object p0

    .line 305
    :pswitch_24
    const-string p0, "MESH_PATH_ERROR_NO_PROXY_INFO"

    return-object p0

    .line 303
    :pswitch_27
    const-string p0, "MESH_INVALID_SECURITY_CAP"

    return-object p0

    .line 301
    :pswitch_2a
    const-string p0, "MESH_INCONSISTENT_PARAMS"

    return-object p0

    .line 299
    :pswitch_2d
    const-string p0, "MESH_INVALID_GTK"

    return-object p0

    .line 297
    :pswitch_30
    const-string p0, "MESH_CONFIRM_TIMEOUT"

    return-object p0

    .line 295
    :pswitch_33
    const-string p0, "MESH_MAX_RETRIES"

    return-object p0

    .line 293
    :pswitch_36
    const-string p0, "MESH_CLOSE_RCVD"

    return-object p0

    .line 291
    :pswitch_39
    const-string p0, "MESH_CONFIG_POLICY_VIOLATION"

    return-object p0

    .line 289
    :pswitch_3c
    const-string p0, "MESH_MAX_PEERS"

    return-object p0

    .line 287
    :pswitch_3f
    const-string p0, "MESH_PEERING_CANCELLED"

    return-object p0

    .line 285
    :pswitch_42
    const-string p0, "INVALID_FTE"

    return-object p0

    .line 283
    :pswitch_45
    const-string p0, "INVALID_MDE"

    return-object p0

    .line 281
    :pswitch_48
    const-string p0, "INVALID_PMKID"

    return-object p0

    .line 279
    :pswitch_4b
    const-string p0, "INVALID_FT_ACTION_FRAME_COUNT"

    return-object p0

    .line 277
    :pswitch_4e
    const-string p0, "EXTERNAL_SERVICE_REQUIREMENTS"

    return-object p0

    .line 275
    :pswitch_51
    const-string p0, "AUTHORIZED_ACCESS_LIMIT_REACHED"

    return-object p0

    .line 273
    :pswitch_54
    const-string p0, "PEERKEY_MISMATCH"

    return-object p0

    .line 271
    :pswitch_57
    const-string p0, "TIMEOUT"

    return-object p0

    .line 269
    :pswitch_5a
    const-string p0, "UNKNOWN_TS_BA"

    return-object p0

    .line 267
    :pswitch_5d
    const-string p0, "END_TS_BA_DLS"

    return-object p0

    .line 265
    :pswitch_60
    const-string p0, "STA_LEAVING"

    return-object p0

    .line 263
    :pswitch_63
    const-string p0, "EXCEEDED_TXOP"

    return-object p0

    .line 261
    :pswitch_66
    const-string p0, "DISASSOC_LOW_ACK"

    return-object p0

    .line 259
    :pswitch_69
    const-string p0, "NOT_ENOUGH_BANDWIDTH"

    return-object p0

    .line 257
    :pswitch_6c
    const-string p0, "UNSPECIFIED_QOS_REASON"

    return-object p0

    .line 255
    :pswitch_6f
    const-string p0, "SERVICE_CHANGE_PRECLUDES_TS"

    return-object p0

    .line 253
    :pswitch_72
    const-string p0, "NOT_AUTHORIZED_THIS_LOCATION"

    return-object p0

    .line 251
    :pswitch_75
    const-string p0, "BAD_CIPHER_OR_AKM"

    return-object p0

    .line 249
    :pswitch_78
    const-string p0, "NO_SSP_ROAMING_AGREEMENT"

    return-object p0

    .line 247
    :pswitch_7b
    const-string p0, "SSP_REQUESTED_DISASSOC"

    return-object p0

    .line 245
    :pswitch_7e
    const-string p0, "TDLS_TEARDOWN_UNSPECIFIED"

    return-object p0

    .line 243
    :pswitch_81
    const-string p0, "TDLS_TEARDOWN_UNREACHABLE"

    return-object p0

    .line 241
    :pswitch_84
    const-string p0, "CIPHER_SUITE_REJECTED"

    return-object p0

    .line 239
    :pswitch_87
    const-string p0, "IEEE_802_1X_AUTH_FAILED"

    return-object p0

    .line 237
    :pswitch_8a
    const-string p0, "INVALID_RSN_IE_CAPAB"

    return-object p0

    .line 235
    :pswitch_8d
    const-string p0, "UNSUPPORTED_RSN_IE_VERSION"

    return-object p0

    .line 233
    :pswitch_90
    const-string p0, "AKMP_NOT_VALID"

    return-object p0

    .line 231
    :pswitch_93
    const-string p0, "PAIRWISE_CIPHER_NOT_VALID"

    return-object p0

    .line 229
    :pswitch_96
    const-string p0, "GROUP_CIPHER_NOT_VALID"

    return-object p0

    .line 227
    :pswitch_99
    const-string p0, "IE_IN_4WAY_DIFFERS"

    return-object p0

    .line 225
    :pswitch_9c
    const-string p0, "GROUP_KEY_UPDATE_TIMEOUT"

    return-object p0

    .line 223
    :pswitch_9f
    const-string p0, "FOURWAY_HANDSHAKE_TIMEOUT"

    return-object p0

    .line 221
    :pswitch_a2
    const-string p0, "MICHAEL_MIC_FAILURE"

    return-object p0

    .line 219
    :pswitch_a5
    const-string p0, "INVALID_IE"

    return-object p0

    .line 217
    :pswitch_a8
    const-string p0, "BSS_TRANSITION_DISASSOC"

    return-object p0

    .line 215
    :pswitch_ab
    const-string p0, "SUPPORTED_CHANNEL_NOT_VALID"

    return-object p0

    .line 213
    :pswitch_ae
    const-string p0, "PWR_CAPABILITY_NOT_VALID"

    return-object p0

    .line 211
    :pswitch_b1
    const-string p0, "STA_REQ_ASSOC_WITHOUT_AUTH"

    return-object p0

    .line 209
    :pswitch_b4
    const-string p0, "DISASSOC_STA_HAS_LEFT"

    return-object p0

    .line 207
    :pswitch_b7
    const-string p0, "CLASS3_FRAME_FROM_NONASSOC_STA"

    return-object p0

    .line 205
    :pswitch_ba
    const-string p0, "CLASS2_FRAME_FROM_NONAUTH_STA"

    return-object p0

    .line 203
    :pswitch_bd
    const-string p0, "DISASSOC_AP_BUSY"

    return-object p0

    .line 201
    :pswitch_c0
    const-string p0, "DISASSOC_DUE_TO_INACTIVITY"

    return-object p0

    .line 199
    :pswitch_c3
    const-string p0, "DEAUTH_LEAVING"

    return-object p0

    .line 197
    :pswitch_c6
    const-string p0, "PREV_AUTH_NOT_VALID"

    return-object p0

    .line 195
    :pswitch_c9
    const-string p0, "UNSPECIFIED"

    return-object p0

    :pswitch_data_cc
    .packed-switch 0x1
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
    .end packed-switch

    :pswitch_data_11e
    .packed-switch 0x2d
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method
