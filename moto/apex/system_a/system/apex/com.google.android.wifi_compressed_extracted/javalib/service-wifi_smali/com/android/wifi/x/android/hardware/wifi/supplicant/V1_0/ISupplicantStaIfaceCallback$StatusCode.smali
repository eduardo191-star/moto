.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$StatusCode;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 1109
    const-string p0, "SUCCESS"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 1112
    const-string p0, "UNSPECIFIED_FAILURE"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 1115
    const-string p0, "TDLS_WAKEUP_ALTERNATE"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 1118
    const-string p0, "TDLS_WAKEUP_REJECT"

    return-object p0

    :cond_17
    const/4 v0, 0x5

    if-ne p0, v0, :cond_1d

    .line 1121
    const-string p0, "SECURITY_DISABLED"

    return-object p0

    :cond_1d
    const/4 v0, 0x6

    if-ne p0, v0, :cond_23

    .line 1124
    const-string p0, "UNACCEPTABLE_LIFETIME"

    return-object p0

    :cond_23
    const/4 v0, 0x7

    if-ne p0, v0, :cond_29

    .line 1127
    const-string p0, "NOT_IN_SAME_BSS"

    return-object p0

    :cond_29
    const/16 v0, 0xa

    if-ne p0, v0, :cond_30

    .line 1130
    const-string p0, "CAPS_UNSUPPORTED"

    return-object p0

    :cond_30
    const/16 v0, 0xb

    if-ne p0, v0, :cond_37

    .line 1133
    const-string p0, "REASSOC_NO_ASSOC"

    return-object p0

    :cond_37
    const/16 v0, 0xc

    if-ne p0, v0, :cond_3e

    .line 1136
    const-string p0, "ASSOC_DENIED_UNSPEC"

    return-object p0

    :cond_3e
    const/16 v0, 0xd

    if-ne p0, v0, :cond_45

    .line 1139
    const-string p0, "NOT_SUPPORTED_AUTH_ALG"

    return-object p0

    :cond_45
    const/16 v0, 0xe

    if-ne p0, v0, :cond_4c

    .line 1142
    const-string p0, "UNKNOWN_AUTH_TRANSACTION"

    return-object p0

    :cond_4c
    const/16 v0, 0xf

    if-ne p0, v0, :cond_53

    .line 1145
    const-string p0, "CHALLENGE_FAIL"

    return-object p0

    :cond_53
    const/16 v0, 0x10

    if-ne p0, v0, :cond_5a

    .line 1148
    const-string p0, "AUTH_TIMEOUT"

    return-object p0

    :cond_5a
    const/16 v0, 0x11

    if-ne p0, v0, :cond_61

    .line 1151
    const-string p0, "AP_UNABLE_TO_HANDLE_NEW_STA"

    return-object p0

    :cond_61
    const/16 v0, 0x12

    if-ne p0, v0, :cond_68

    .line 1154
    const-string p0, "ASSOC_DENIED_RATES"

    return-object p0

    :cond_68
    const/16 v0, 0x13

    if-ne p0, v0, :cond_6f

    .line 1157
    const-string p0, "ASSOC_DENIED_NOSHORT"

    return-object p0

    :cond_6f
    const/16 v0, 0x16

    if-ne p0, v0, :cond_76

    .line 1160
    const-string p0, "SPEC_MGMT_REQUIRED"

    return-object p0

    :cond_76
    const/16 v0, 0x17

    if-ne p0, v0, :cond_7d

    .line 1163
    const-string p0, "PWR_CAPABILITY_NOT_VALID"

    return-object p0

    :cond_7d
    const/16 v0, 0x18

    if-ne p0, v0, :cond_84

    .line 1166
    const-string p0, "SUPPORTED_CHANNEL_NOT_VALID"

    return-object p0

    :cond_84
    const/16 v0, 0x19

    if-ne p0, v0, :cond_8b

    .line 1169
    const-string p0, "ASSOC_DENIED_NO_SHORT_SLOT_TIME"

    return-object p0

    :cond_8b
    const/16 v0, 0x1b

    if-ne p0, v0, :cond_92

    .line 1172
    const-string p0, "ASSOC_DENIED_NO_HT"

    return-object p0

    :cond_92
    const/16 v0, 0x1c

    if-ne p0, v0, :cond_99

    .line 1175
    const-string p0, "R0KH_UNREACHABLE"

    return-object p0

    :cond_99
    const/16 v0, 0x1d

    if-ne p0, v0, :cond_a0

    .line 1178
    const-string p0, "ASSOC_DENIED_NO_PCO"

    return-object p0

    :cond_a0
    const/16 v0, 0x1e

    if-ne p0, v0, :cond_a7

    .line 1181
    const-string p0, "ASSOC_REJECTED_TEMPORARILY"

    return-object p0

    :cond_a7
    const/16 v0, 0x1f

    if-ne p0, v0, :cond_ae

    .line 1184
    const-string p0, "ROBUST_MGMT_FRAME_POLICY_VIOLATION"

    return-object p0

    :cond_ae
    const/16 v0, 0x20

    if-ne p0, v0, :cond_b5

    .line 1187
    const-string p0, "UNSPECIFIED_QOS_FAILURE"

    return-object p0

    :cond_b5
    const/16 v0, 0x21

    if-ne p0, v0, :cond_bc

    .line 1190
    const-string p0, "DENIED_INSUFFICIENT_BANDWIDTH"

    return-object p0

    :cond_bc
    const/16 v0, 0x22

    if-ne p0, v0, :cond_c3

    .line 1193
    const-string p0, "DENIED_POOR_CHANNEL_CONDITIONS"

    return-object p0

    :cond_c3
    const/16 v0, 0x23

    if-ne p0, v0, :cond_ca

    .line 1196
    const-string p0, "DENIED_QOS_NOT_SUPPORTED"

    return-object p0

    :cond_ca
    const/16 v0, 0x25

    if-ne p0, v0, :cond_d1

    .line 1199
    const-string p0, "REQUEST_DECLINED"

    return-object p0

    :cond_d1
    const/16 v0, 0x26

    if-ne p0, v0, :cond_d8

    .line 1202
    const-string p0, "INVALID_PARAMETERS"

    return-object p0

    :cond_d8
    const/16 v0, 0x27

    if-ne p0, v0, :cond_df

    .line 1205
    const-string p0, "REJECTED_WITH_SUGGESTED_CHANGES"

    return-object p0

    :cond_df
    const/16 v0, 0x28

    if-ne p0, v0, :cond_e6

    .line 1208
    const-string p0, "INVALID_IE"

    return-object p0

    :cond_e6
    const/16 v0, 0x29

    if-ne p0, v0, :cond_ed

    .line 1211
    const-string p0, "GROUP_CIPHER_NOT_VALID"

    return-object p0

    :cond_ed
    const/16 v0, 0x2a

    if-ne p0, v0, :cond_f4

    .line 1214
    const-string p0, "PAIRWISE_CIPHER_NOT_VALID"

    return-object p0

    :cond_f4
    const/16 v0, 0x2b

    if-ne p0, v0, :cond_fb

    .line 1217
    const-string p0, "AKMP_NOT_VALID"

    return-object p0

    :cond_fb
    const/16 v0, 0x2c

    if-ne p0, v0, :cond_102

    .line 1220
    const-string p0, "UNSUPPORTED_RSN_IE_VERSION"

    return-object p0

    :cond_102
    const/16 v0, 0x2d

    if-ne p0, v0, :cond_109

    .line 1223
    const-string p0, "INVALID_RSN_IE_CAPAB"

    return-object p0

    :cond_109
    const/16 v0, 0x2e

    if-ne p0, v0, :cond_110

    .line 1226
    const-string p0, "CIPHER_REJECTED_PER_POLICY"

    return-object p0

    :cond_110
    const/16 v0, 0x2f

    if-ne p0, v0, :cond_117

    .line 1229
    const-string p0, "TS_NOT_CREATED"

    return-object p0

    :cond_117
    const/16 v0, 0x30

    if-ne p0, v0, :cond_11e

    .line 1232
    const-string p0, "DIRECT_LINK_NOT_ALLOWED"

    return-object p0

    :cond_11e
    const/16 v0, 0x31

    if-ne p0, v0, :cond_125

    .line 1235
    const-string p0, "DEST_STA_NOT_PRESENT"

    return-object p0

    :cond_125
    const/16 v0, 0x32

    if-ne p0, v0, :cond_12c

    .line 1238
    const-string p0, "DEST_STA_NOT_QOS_STA"

    return-object p0

    :cond_12c
    const/16 v0, 0x33

    if-ne p0, v0, :cond_133

    .line 1241
    const-string p0, "ASSOC_DENIED_LISTEN_INT_TOO_LARGE"

    return-object p0

    :cond_133
    const/16 v0, 0x34

    if-ne p0, v0, :cond_13a

    .line 1244
    const-string p0, "INVALID_FT_ACTION_FRAME_COUNT"

    return-object p0

    :cond_13a
    const/16 v0, 0x35

    if-ne p0, v0, :cond_141

    .line 1247
    const-string p0, "INVALID_PMKID"

    return-object p0

    :cond_141
    const/16 v0, 0x36

    if-ne p0, v0, :cond_148

    .line 1250
    const-string p0, "INVALID_MDIE"

    return-object p0

    :cond_148
    const/16 v0, 0x37

    if-ne p0, v0, :cond_14f

    .line 1253
    const-string p0, "INVALID_FTIE"

    return-object p0

    :cond_14f
    const/16 v0, 0x38

    if-ne p0, v0, :cond_156

    .line 1256
    const-string p0, "REQUESTED_TCLAS_NOT_SUPPORTED"

    return-object p0

    :cond_156
    const/16 v0, 0x39

    if-ne p0, v0, :cond_15d

    .line 1259
    const-string p0, "INSUFFICIENT_TCLAS_PROCESSING_RESOURCES"

    return-object p0

    :cond_15d
    const/16 v0, 0x3a

    if-ne p0, v0, :cond_164

    .line 1262
    const-string p0, "TRY_ANOTHER_BSS"

    return-object p0

    :cond_164
    const/16 v0, 0x3b

    if-ne p0, v0, :cond_16b

    .line 1265
    const-string p0, "GAS_ADV_PROTO_NOT_SUPPORTED"

    return-object p0

    :cond_16b
    const/16 v0, 0x3c

    if-ne p0, v0, :cond_172

    .line 1268
    const-string p0, "NO_OUTSTANDING_GAS_REQ"

    return-object p0

    :cond_172
    const/16 v0, 0x3d

    if-ne p0, v0, :cond_179

    .line 1271
    const-string p0, "GAS_RESP_NOT_RECEIVED"

    return-object p0

    :cond_179
    const/16 v0, 0x3e

    if-ne p0, v0, :cond_180

    .line 1274
    const-string p0, "STA_TIMED_OUT_WAITING_FOR_GAS_RESP"

    return-object p0

    :cond_180
    const/16 v0, 0x3f

    if-ne p0, v0, :cond_187

    .line 1277
    const-string p0, "GAS_RESP_LARGER_THAN_LIMIT"

    return-object p0

    :cond_187
    const/16 v0, 0x40

    if-ne p0, v0, :cond_18e

    .line 1280
    const-string p0, "REQ_REFUSED_HOME"

    return-object p0

    :cond_18e
    const/16 v0, 0x41

    if-ne p0, v0, :cond_195

    .line 1283
    const-string p0, "ADV_SRV_UNREACHABLE"

    return-object p0

    :cond_195
    const/16 v0, 0x43

    if-ne p0, v0, :cond_19c

    .line 1286
    const-string p0, "REQ_REFUSED_SSPN"

    return-object p0

    :cond_19c
    const/16 v0, 0x44

    if-ne p0, v0, :cond_1a3

    .line 1289
    const-string p0, "REQ_REFUSED_UNAUTH_ACCESS"

    return-object p0

    :cond_1a3
    const/16 v0, 0x48

    if-ne p0, v0, :cond_1aa

    .line 1292
    const-string p0, "INVALID_RSNIE"

    return-object p0

    :cond_1aa
    const/16 v0, 0x49

    if-ne p0, v0, :cond_1b1

    .line 1295
    const-string p0, "U_APSD_COEX_NOT_SUPPORTED"

    return-object p0

    :cond_1b1
    const/16 v0, 0x4a

    if-ne p0, v0, :cond_1b8

    .line 1298
    const-string p0, "U_APSD_COEX_MODE_NOT_SUPPORTED"

    return-object p0

    :cond_1b8
    const/16 v0, 0x4b

    if-ne p0, v0, :cond_1bf

    .line 1301
    const-string p0, "BAD_INTERVAL_WITH_U_APSD_COEX"

    return-object p0

    :cond_1bf
    const/16 v0, 0x4c

    if-ne p0, v0, :cond_1c6

    .line 1304
    const-string p0, "ANTI_CLOGGING_TOKEN_REQ"

    return-object p0

    :cond_1c6
    const/16 v0, 0x4d

    if-ne p0, v0, :cond_1cd

    .line 1307
    const-string p0, "FINITE_CYCLIC_GROUP_NOT_SUPPORTED"

    return-object p0

    :cond_1cd
    const/16 v0, 0x4e

    if-ne p0, v0, :cond_1d4

    .line 1310
    const-string p0, "CANNOT_FIND_ALT_TBTT"

    return-object p0

    :cond_1d4
    const/16 v0, 0x4f

    if-ne p0, v0, :cond_1db

    .line 1313
    const-string p0, "TRANSMISSION_FAILURE"

    return-object p0

    :cond_1db
    const/16 v0, 0x50

    if-ne p0, v0, :cond_1e2

    .line 1316
    const-string p0, "REQ_TCLAS_NOT_SUPPORTED"

    return-object p0

    :cond_1e2
    const/16 v0, 0x51

    if-ne p0, v0, :cond_1e9

    .line 1319
    const-string p0, "TCLAS_RESOURCES_EXCHAUSTED"

    return-object p0

    :cond_1e9
    const/16 v0, 0x52

    if-ne p0, v0, :cond_1f0

    .line 1322
    const-string p0, "REJECTED_WITH_SUGGESTED_BSS_TRANSITION"

    return-object p0

    :cond_1f0
    const/16 v0, 0x53

    if-ne p0, v0, :cond_1f7

    .line 1325
    const-string p0, "REJECT_WITH_SCHEDULE"

    return-object p0

    :cond_1f7
    const/16 v0, 0x54

    if-ne p0, v0, :cond_1fe

    .line 1328
    const-string p0, "REJECT_NO_WAKEUP_SPECIFIED"

    return-object p0

    :cond_1fe
    const/16 v0, 0x55

    if-ne p0, v0, :cond_205

    .line 1331
    const-string p0, "SUCCESS_POWER_SAVE_MODE"

    return-object p0

    :cond_205
    const/16 v0, 0x56

    if-ne p0, v0, :cond_20c

    .line 1334
    const-string p0, "PENDING_ADMITTING_FST_SESSION"

    return-object p0

    :cond_20c
    const/16 v0, 0x57

    if-ne p0, v0, :cond_213

    .line 1337
    const-string p0, "PERFORMING_FST_NOW"

    return-object p0

    :cond_213
    const/16 v0, 0x58

    if-ne p0, v0, :cond_21a

    .line 1340
    const-string p0, "PENDING_GAP_IN_BA_WINDOW"

    return-object p0

    :cond_21a
    const/16 v0, 0x59

    if-ne p0, v0, :cond_221

    .line 1343
    const-string p0, "REJECT_U_PID_SETTING"

    return-object p0

    :cond_221
    const/16 v0, 0x5c

    if-ne p0, v0, :cond_228

    .line 1346
    const-string p0, "REFUSED_EXTERNAL_REASON"

    return-object p0

    :cond_228
    const/16 v0, 0x5d

    if-ne p0, v0, :cond_22f

    .line 1349
    const-string p0, "REFUSED_AP_OUT_OF_MEMORY"

    return-object p0

    :cond_22f
    const/16 v0, 0x5e

    if-ne p0, v0, :cond_236

    .line 1352
    const-string p0, "REJECTED_EMERGENCY_SERVICE_NOT_SUPPORTED"

    return-object p0

    :cond_236
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_23d

    .line 1355
    const-string p0, "QUERY_RESP_OUTSTANDING"

    return-object p0

    :cond_23d
    const/16 v0, 0x60

    if-ne p0, v0, :cond_244

    .line 1358
    const-string p0, "REJECT_DSE_BAND"

    return-object p0

    :cond_244
    const/16 v0, 0x61

    if-ne p0, v0, :cond_24b

    .line 1361
    const-string p0, "TCLAS_PROCESSING_TERMINATED"

    return-object p0

    :cond_24b
    const/16 v0, 0x62

    if-ne p0, v0, :cond_252

    .line 1364
    const-string p0, "TS_SCHEDULE_CONFLICT"

    return-object p0

    :cond_252
    const/16 v0, 0x63

    if-ne p0, v0, :cond_259

    .line 1367
    const-string p0, "DENIED_WITH_SUGGESTED_BAND_AND_CHANNEL"

    return-object p0

    :cond_259
    const/16 v0, 0x64

    if-ne p0, v0, :cond_260

    .line 1370
    const-string p0, "MCCAOP_RESERVATION_CONFLICT"

    return-object p0

    :cond_260
    const/16 v0, 0x65

    if-ne p0, v0, :cond_267

    .line 1373
    const-string p0, "MAF_LIMIT_EXCEEDED"

    return-object p0

    :cond_267
    const/16 v0, 0x66

    if-ne p0, v0, :cond_26e

    .line 1376
    const-string p0, "MCCA_TRACK_LIMIT_EXCEEDED"

    return-object p0

    :cond_26e
    const/16 v0, 0x67

    if-ne p0, v0, :cond_275

    .line 1379
    const-string p0, "DENIED_DUE_TO_SPECTRUM_MANAGEMENT"

    return-object p0

    :cond_275
    const/16 v0, 0x68

    if-ne p0, v0, :cond_27c

    .line 1382
    const-string p0, "ASSOC_DENIED_NO_VHT"

    return-object p0

    :cond_27c
    const/16 v0, 0x69

    if-ne p0, v0, :cond_283

    .line 1385
    const-string p0, "ENABLEMENT_DENIED"

    return-object p0

    :cond_283
    const/16 v0, 0x6a

    if-ne p0, v0, :cond_28a

    .line 1388
    const-string p0, "RESTRICTION_FROM_AUTHORIZED_GDB"

    return-object p0

    :cond_28a
    const/16 v0, 0x6b

    if-ne p0, v0, :cond_291

    .line 1391
    const-string p0, "AUTHORIZATION_DEENABLED"

    return-object p0

    :cond_291
    const/16 v0, 0x70

    if-ne p0, v0, :cond_298

    .line 1394
    const-string p0, "FILS_AUTHENTICATION_FAILURE"

    return-object p0

    :cond_298
    const/16 v0, 0x71

    if-ne p0, v0, :cond_29f

    .line 1397
    const-string p0, "UNKNOWN_AUTHENTICATION_SERVER"

    return-object p0

    .line 1399
    :cond_29f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
