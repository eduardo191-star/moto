.class public final Lcom/android/org/conscrypt/metrics/ConscryptStatsLog;
.super Ljava/lang/Object;
.source "ConscryptStatsLog.java"


# static fields
.field public static final blacklist ANNOTATION_ID_DEFAULT_STATE:B = 0x6t

.field public static final blacklist ANNOTATION_ID_EXCLUSIVE_STATE:B = 0x4t

.field public static final blacklist ANNOTATION_ID_IS_UID:B = 0x1t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD:B = 0x3t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B = 0x5t

.field public static final blacklist ANNOTATION_ID_STATE_NESTED:B = 0x8t

.field public static final blacklist ANNOTATION_ID_TRIGGER_STATE_RESET:B = 0x7t

.field public static final blacklist ANNOTATION_ID_TRUNCATE_TIMESTAMP:B = 0x2t

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED:I = 0x477

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_BUILT_IN:I = 0x2

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_FILE:I = 0x3

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_TEST:I = 0x1

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_BUILT_IN:I = 0x5

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_FILE:I = 0x6

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_TEST:I = 0x4

.field public static final blacklist CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED:I = 0x3a6

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_EXPIRED:I = 0x4

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_NOT_FOUND:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_PARSING_FAILED:I = 0x3

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_SUCCESS:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED:I = 0x3dd

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_DEVICE_WIDE_ENABLED:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_DRY_RUN:I = 0x5

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_NSCONFIG_APP_OPT_IN:I = 0x3

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_NSCONFIG_DOMAIN_OPT_IN:I = 0x4

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_SDK_TARGET_DEFAULT_ENABLED:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_UNKNOWN:I = 0x0

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAILURE_NO_SCTS_FOUND:I = 0x3

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAILURE_SCTS_NOT_COMPLIANT:I = 0x4

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_DATE_EXPIRED:I = 0x8

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_DATE_INVALID:I = 0x7

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_NOT_COMPLIANT:I = 0x6

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_NO_LOG_LIST_AVAILABLE:I = 0x5

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_GENERIC_FAILURE:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_SUCCESS:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_UNKNOWN:I = 0x0

.field public static final blacklist CONSCRYPT_SERVICE_USED:I = 0x3c5

.field public static final blacklist CONSCRYPT_SERVICE_USED__ALGORITHM__CIPHER:I = 0x1

.field public static final blacklist CONSCRYPT_SERVICE_USED__ALGORITHM__SIGNATURE:I = 0x2

.field public static final blacklist CONSCRYPT_SERVICE_USED__ALGORITHM__UNKNOWN_ALGORITHM:I = 0x0

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__AES:I = 0x1

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__ARC4:I = 0x8

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__BLOWFISH:I = 0x5

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__CHACHA20:I = 0x6

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__DES:I = 0x2

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__DESEDE:I = 0x3

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__DSA:I = 0x4

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__RSA:I = 0x7

.field public static final blacklist CONSCRYPT_SERVICE_USED__CIPHER__UNKNOWN_CIPHER:I = 0x0

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__CBC:I = 0x1

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__CFB:I = 0x4

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__CTR:I = 0x2

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__CTS:I = 0x5

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__ECB:I = 0x3

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__GCM:I = 0x6

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__GCM_SIV:I = 0x7

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__NO_MODE:I = 0x0

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__OFB:I = 0x8

.field public static final blacklist CONSCRYPT_SERVICE_USED__MODE__POLY1305:I = 0x9

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__ISO10126:I = 0x8

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__NO_PADDING:I = 0x0

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA1:I = 0x5

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA224:I = 0x4

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA256:I = 0x3

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA384:I = 0x2

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA512:I = 0x1

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__PKCS1:I = 0x6

.field public static final blacklist CONSCRYPT_SERVICE_USED__PADDING__PKCS5:I = 0x7

.field public static final blacklist TLS_HANDSHAKE_REPORTED:I = 0x13d

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_AES_128_GCM_SHA256:I = 0x1301

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_AES_256_GCM_SHA384:I = 0x1302

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_CHACHA20_POLY1305_SHA256:I = 0x1303

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_CIPHER_FAILED:I = 0xffff

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA:I = 0xc009

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256:I = 0xc02b

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA:I = 0xc00a

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384:I = 0xc02c

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256:I = 0xcca9

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA:I = 0xc035

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA:I = 0xc036

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256:I = 0xccac

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA:I = 0xc013

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256:I = 0xc02f

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA:I = 0xc014

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384:I = 0xc030

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256:I = 0xcca8

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA:I = 0x8c

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_256_CBC_SHA:I = 0x8d

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_3DES_EDE_CBC_SHA:I = 0xa

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_128_CBC_SHA:I = 0x2f

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_128_GCM_SHA256:I = 0x9c

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_CBC_SHA:I = 0x35

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384:I = 0x9d

.field public static final blacklist TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__UNKNOWN_CIPHER_SUITE:I = 0x0

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__SSL_V3:I = 0x1

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_PROTO_FAILED:I = 0xffff

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1:I = 0x2

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_1:I = 0x3

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_2:I = 0x4

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_3:I = 0x5

.field public static final blacklist TLS_HANDSHAKE_REPORTED__PROTOCOL__UNKNOWN_PROTO:I = 0x0

.field public static final blacklist TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_GMS:I = 0x2

.field public static final blacklist TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_MAINLINE:I = 0x1

.field public static final blacklist TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_UNBUNDLED:I = 0x3

.field public static final blacklist TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_UNKNOWN:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist write(IIII)V
    .registers 6
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I

    .line 229
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 230
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 231
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 232
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 233
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 234
    const/16 v1, 0x477

    if-ne v1, p0, :cond_18

    .line 235
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 238
    :cond_18
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 239
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 240
    return-void
.end method

.method public static blacklist write(IIIII)V
    .registers 7
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I

    .line 243
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 244
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 245
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 246
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 247
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 248
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 250
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 251
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 252
    return-void
.end method

.method public static blacklist write(IIIIII)V
    .registers 8
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I

    .line 255
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 256
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 257
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 258
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 259
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 260
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 261
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 263
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 264
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 265
    return-void
.end method

.method public static blacklist write(IIIIIIIIII)V
    .registers 12
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # I
    .param p8, "arg8"    # I
    .param p9, "arg9"    # I

    .line 268
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 269
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 270
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 271
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 272
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 273
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 274
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 275
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 276
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 277
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 278
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 279
    const/16 v1, 0x3dd

    if-ne v1, p0, :cond_2a

    .line 280
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 283
    :cond_2a
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 284
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 285
    return-void
.end method

.method public static blacklist write(IZIIII[I)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # Z
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # [I

    .line 212
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 213
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 214
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 215
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 216
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 217
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 218
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 219
    if-nez p6, :cond_1c

    const/4 v1, 0x0

    new-array v1, v1, [I

    goto :goto_1d

    :cond_1c
    move-object v1, p6

    :goto_1d
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 220
    const/16 v1, 0x13d

    if-ne v1, p0, :cond_28

    .line 221
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 224
    :cond_28
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 225
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 226
    return-void
.end method
