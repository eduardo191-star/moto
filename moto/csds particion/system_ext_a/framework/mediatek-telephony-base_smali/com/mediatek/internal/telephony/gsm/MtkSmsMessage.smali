.class public Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
.super Lcom/android/internal/telephony/gsm/SmsMessage;
.source "MtkSmsMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    }
.end annotation


# static fields
.field public static final blacklist ENCODING_7BIT_LOCKING:I = 0xc

.field public static final blacklist ENCODING_7BIT_LOCKING_SINGLE:I = 0xd

.field public static final blacklist ENCODING_7BIT_SINGLE:I = 0xb

.field private static final blacklist ENG:Z

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkSmsMessage"

.field public static final blacklist MASK_MESSAGE_TYPE_INDICATOR:I = 0x3

.field public static final blacklist MASK_USER_DATA_HEADER_INDICATOR:I = 0x40

.field public static final blacklist MASK_VALIDITY_PERIOD_FORMAT:I = 0x18

.field public static final blacklist MASK_VALIDITY_PERIOD_FORMAT_ABSOLUTE:I = 0x18

.field public static final blacklist MASK_VALIDITY_PERIOD_FORMAT_ENHANCED:I = 0x8

.field public static final blacklist MASK_VALIDITY_PERIOD_FORMAT_NONE:I = 0x0

.field public static final blacklist MASK_VALIDITY_PERIOD_FORMAT_RELATIVE:I = 0x10


# instance fields
.field protected blacklist absoluteValidityPeriod:I

.field protected blacklist mDestinationAddress:Ljava/lang/String;

.field private blacklist mEncodingType:I

.field protected blacklist mwiCount:I

.field protected blacklist mwiType:I

.field protected blacklist relativeValidityPeriod:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 85
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 83
    invoke-direct {p0}, Lcom/android/internal/telephony/gsm/SmsMessage;-><init>()V

    .line 89
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mEncodingType:I

    .line 112
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mwiType:I

    .line 114
    iput v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mwiCount:I

    return-void
.end method

.method public static blacklist calculateLength(Ljava/lang/CharSequence;ZI)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .registers 8
    .param p0, "msgBody"    # Ljava/lang/CharSequence;
    .param p1, "use7bitOnly"    # Z
    .param p2, "encodingType"    # I

    .line 1172
    const/4 v0, 0x0

    .line 1173
    .local v0, "newMsgBody":Ljava/lang/CharSequence;
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    .line 1174
    .local v1, "r":Landroid/content/res/Resources;
    const v2, 0x1110234

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1175
    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/android/internal/telephony/Sms7BitEncodingTranslator;->translate(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    move-result-object v0

    .line 1177
    :cond_13
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 1178
    move-object v0, p0

    .line 1180
    :cond_1a
    invoke-static {v0, p1}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptets(Ljava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v2

    .line 1182
    .local v2, "ted":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    const/4 v3, 0x3

    const-string v4, "MtkSmsMessage"

    if-ne p2, v3, :cond_29

    .line 1183
    const-string v3, "input mode is unicode"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    const/4 v2, 0x0

    .line 1186
    :cond_29
    if-nez v2, :cond_35

    .line 1187
    const-string v3, "7-bit encoding fail"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    invoke-static {v0}, Lcom/android/internal/telephony/SmsMessageBase;->calcUnicodeEncodingDetails(Ljava/lang/CharSequence;)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v3

    return-object v3

    .line 1190
    :cond_35
    return-object v2
.end method

.method public static blacklist computeRemainUserDataLength(Z[I)I
    .registers 5
    .param p0, "inSeptets"    # Z
    .param p1, "headerElt"    # [I

    .line 1128
    const/4 v0, 0x0

    .line 1130
    .local v0, "headerBytes":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_17

    .line 1131
    aget v2, p1, v1

    sparse-switch v2, :sswitch_data_24

    goto :goto_14

    .line 1139
    :sswitch_b
    add-int/lit8 v0, v0, 0x3

    .line 1140
    goto :goto_14

    .line 1136
    :sswitch_e
    add-int/lit8 v0, v0, 0x3

    .line 1137
    goto :goto_14

    .line 1133
    :sswitch_11
    add-int/lit8 v0, v0, 0x5

    .line 1134
    nop

    .line 1130
    :goto_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1146
    .end local v1    # "i":I
    :cond_17
    if-eqz v0, :cond_1b

    .line 1147
    add-int/lit8 v0, v0, 0x1

    .line 1150
    :cond_1b
    rsub-int v1, v0, 0x8c

    .line 1151
    .local v1, "count":I
    if-eqz p0, :cond_23

    .line 1152
    mul-int/lit8 v2, v1, 0x8

    div-int/lit8 v1, v2, 0x7

    .line 1158
    :cond_23
    return v1

    :sswitch_data_24
    .sparse-switch
        0x0 -> :sswitch_11
        0x24 -> :sswitch_e
        0x25 -> :sswitch_b
    .end sparse-switch
.end method

.method public static blacklist createFromEfRecord(I[B)Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    .registers 9
    .param p0, "index"    # I
    .param p1, "data"    # [B

    .line 159
    const-string v0, "MtkSmsMessage"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;-><init>()V

    .line 161
    .local v2, "msg":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    iput p0, v2, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mIndexOnIcc:I

    .line 166
    const/4 v3, 0x0

    aget-byte v4, p1, v3

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-nez v4, :cond_17

    .line 167
    const-string v3, "SMS parsing failed: Trying to parse a free record"

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    return-object v1

    .line 171
    :cond_17
    aget-byte v4, p1, v3

    and-int/lit8 v4, v4, 0x7

    iput v4, v2, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mStatusOnIcc:I

    .line 174
    array-length v4, p1

    sub-int/2addr v4, v5

    .line 178
    .local v4, "size":I
    new-array v6, v4, [B

    .line 179
    .local v6, "pdu":[B
    invoke-static {p1, v5, v6, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    invoke-virtual {v2, v6}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->parsePdu([B)V
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_27} :catch_28

    .line 181
    return-object v2

    .line 182
    .end local v2    # "msg":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    .end local v4    # "size":I
    .end local v6    # "pdu":[B
    :catch_28
    move-exception v2

    .line 183
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "SMS PDU parsing failed: "

    invoke-static {v0, v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    return-object v1
.end method

.method public static blacklist createFromPdu([B)Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    .registers 5
    .param p0, "pdu"    # [B

    .line 135
    const-string v0, "MtkSmsMessage"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;-><init>()V

    .line 136
    .local v2, "msg":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    invoke-virtual {v2, p0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->parsePdu([B)V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_b} :catch_13
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_b} :catch_c

    .line 137
    return-object v2

    .line 141
    .end local v2    # "msg":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;
    :catch_c
    move-exception v2

    .line 142
    .local v2, "e":Ljava/lang/OutOfMemoryError;
    const-string v3, "SMS PDU parsing failed with out of memory: "

    invoke-static {v0, v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 143
    return-object v1

    .line 138
    .end local v2    # "e":Ljava/lang/OutOfMemoryError;
    :catch_13
    move-exception v2

    .line 139
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "SMS PDU parsing failed: "

    invoke-static {v0, v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 140
    return-object v1
.end method

.method private static blacklist encodeStringWithSpecialLang(Ljava/lang/CharSequence;ILcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)Z
    .registers 12
    .param p0, "msgBody"    # Ljava/lang/CharSequence;
    .param p1, "language"    # I
    .param p2, "ted"    # Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    .line 998
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptetsUsingTables(Ljava/lang/CharSequence;ZII)I

    move-result v2

    .line 1000
    .local v2, "septets":I
    const-string v3, " "

    const-string v4, "MtkSmsMessage"

    const/4 v5, -0x1

    if-eq v2, v5, :cond_48

    .line 1002
    iput v2, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitCount:I

    .line 1003
    const/16 v1, 0xa0

    if-le v2, v1, :cond_1f

    .line 1004
    div-int/lit16 v1, v2, 0x99

    add-int/2addr v1, v0

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1005
    rem-int/lit16 v1, v2, 0x99

    rsub-int v1, v1, 0x99

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    goto :goto_25

    .line 1008
    :cond_1f
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1009
    rsub-int v1, v2, 0xa0

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    .line 1011
    :goto_25
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1012
    iput v5, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 1013
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Try Default: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1014
    return v0

    .line 1020
    :cond_48
    invoke-static {p0, v0, v1, p1}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptetsUsingTables(Ljava/lang/CharSequence;ZII)I

    move-result v2

    .line 1022
    const/16 v6, 0x25

    const v7, 0xffff

    if-eq v2, v5, :cond_9c

    .line 1024
    filled-new-array {v6, v7}, [I

    move-result-object v5

    .line 1025
    .local v5, "headerElt":[I
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1027
    .local v6, "maxLength":I
    iput v2, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitCount:I

    .line 1028
    if-le v2, v6, :cond_71

    .line 1029
    aput v1, v5, v0

    .line 1030
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1032
    div-int v1, v2, v6

    add-int/2addr v1, v0

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1033
    rem-int v1, v2, v6

    sub-int v1, v6, v1

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    goto :goto_77

    .line 1035
    :cond_71
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1036
    sub-int v1, v6, v2

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    .line 1038
    :goto_77
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1039
    iput-boolean v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    .line 1040
    iput p1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 1041
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Try Locking Shift: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    return v0

    .line 1048
    .end local v5    # "headerElt":[I
    .end local v6    # "maxLength":I
    :cond_9c
    invoke-static {p0, v0, p1, v1}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptetsUsingTables(Ljava/lang/CharSequence;ZII)I

    move-result v2

    .line 1050
    const/16 v8, 0x24

    if-eq v2, v5, :cond_ed

    .line 1052
    filled-new-array {v8, v7}, [I

    move-result-object v5

    .line 1053
    .restart local v5    # "headerElt":[I
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1055
    .restart local v6    # "maxLength":I
    iput v2, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitCount:I

    .line 1056
    if-le v2, v6, :cond_c2

    .line 1057
    aput v1, v5, v0

    .line 1058
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1060
    div-int v1, v2, v6

    add-int/2addr v1, v0

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1061
    rem-int v1, v2, v6

    sub-int v1, v6, v1

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    goto :goto_c8

    .line 1063
    :cond_c2
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1064
    sub-int v1, v6, v2

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    .line 1066
    :goto_c8
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1067
    iput-boolean v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    .line 1068
    iput p1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 1069
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Try Single Shift: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    return v0

    .line 1076
    .end local v5    # "headerElt":[I
    .end local v6    # "maxLength":I
    :cond_ed
    invoke-static {p0, v0, p1, p1}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptetsUsingTables(Ljava/lang/CharSequence;ZII)I

    move-result v2

    .line 1078
    if-eq v2, v5, :cond_13f

    .line 1079
    filled-new-array {v6, v8, v7}, [I

    move-result-object v5

    .line 1083
    .restart local v5    # "headerElt":[I
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1085
    .restart local v6    # "maxLength":I
    iput v2, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitCount:I

    .line 1086
    if-le v2, v6, :cond_112

    .line 1087
    const/4 v7, 0x2

    aput v1, v5, v7

    .line 1088
    invoke-static {v0, v5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->computeRemainUserDataLength(Z[I)I

    move-result v6

    .line 1090
    div-int v1, v2, v6

    add-int/2addr v1, v0

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1091
    rem-int v1, v2, v6

    sub-int v1, v6, v1

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    goto :goto_118

    .line 1093
    :cond_112
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->msgCount:I

    .line 1094
    sub-int v1, v6, v2

    iput v1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitsRemaining:I

    .line 1096
    :goto_118
    iput v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1097
    iput-boolean v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    .line 1098
    iput-boolean v0, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    .line 1099
    iput p1, p2, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 1100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Try Locking & Single Shift: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    return v0

    .line 1104
    .end local v5    # "headerElt":[I
    .end local v6    # "maxLength":I
    :cond_13f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Use UCS2"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1105
    return v1
.end method

.method private static blacklist getCurrentSysLanguage()I
    .registers 3

    .line 1112
    const-string v0, "persist.sys.language"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1113
    .local v0, "language":Ljava/lang/String;
    if-nez v0, :cond_f

    .line 1114
    const-string v2, "ro.product.locale.language"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1117
    :cond_f
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1119
    const/4 v1, -0x1

    .local v1, "ret":I
    goto :goto_1a

    .line 1121
    .end local v1    # "ret":I
    :cond_19
    const/4 v1, -0x1

    .line 1124
    .restart local v1    # "ret":I
    :goto_1a
    return v1
.end method

.method private static blacklist getDeliverPduHead(Ljava/lang/String;Ljava/lang/String;BLcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;)Ljava/io/ByteArrayOutputStream;
    .registers 12
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "originalAddress"    # Ljava/lang/String;
    .param p2, "mtiByte"    # B
    .param p3, "ret"    # Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;

    .line 938
    const-string v0, "MtkSmsMessage"

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0xb4

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 941
    .local v1, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez p0, :cond_f

    .line 942
    const/4 v2, 0x0

    iput-object v2, p3, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedScAddress:[B

    goto :goto_15

    .line 944
    :cond_f
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->networkPortionToCalledPartyBCDWithLength(Ljava/lang/String;)[B

    move-result-object v2

    iput-object v2, p3, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedScAddress:[B

    .line 949
    :goto_15
    invoke-virtual {v1, p2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 953
    invoke-static {p1}, Landroid/telephony/PhoneNumberUtils;->networkPortionToCalledPartyBCD(Ljava/lang/String;)[B

    move-result-object v2

    .line 955
    .local v2, "oaBytes":[B
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_38

    .line 957
    array-length v0, v2

    sub-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x2

    .line 958
    array-length v5, v2

    sub-int/2addr v5, v4

    aget-byte v5, v2, v5

    const/16 v6, 0xf0

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_2e

    goto :goto_2f

    :cond_2e
    move v4, v3

    :goto_2f
    sub-int/2addr v0, v4

    .line 957
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 959
    array-length v0, v2

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_8d

    .line 962
    :cond_38
    :try_start_38
    invoke-static {p1}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPacked(Ljava/lang/String;)[B

    move-result-object v5
    :try_end_3c
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_38 .. :try_end_3c} :catch_3e

    move-object v2, v5

    .line 965
    goto :goto_55

    .line 963
    :catch_3e
    move-exception v5

    .line 964
    .local v5, "ex":Lcom/android/internal/telephony/EncodeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ex:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 967
    .end local v5    # "ex":Lcom/android/internal/telephony/EncodeException;
    :goto_55
    if-eqz v2, :cond_80

    .line 969
    array-length v5, v2

    sub-int/2addr v5, v4

    mul-int/lit8 v5, v5, 0x2

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 970
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "oaBytes length = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    array-length v6, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    const/16 v0, 0xd0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 974
    array-length v0, v2

    sub-int/2addr v0, v4

    invoke-virtual {v1, v2, v4, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_8d

    .line 976
    :cond_80
    const-string v4, "write a empty address for deliver pdu"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 977
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 978
    const/16 v0, 0x91

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 983
    :goto_8d
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 985
    return-object v1
.end method

.method public static blacklist getDeliverPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BJII)Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    .registers 24
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "originalAddress"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "header"    # [B
    .param p4, "timestamp"    # J
    .param p6, "encoding"    # I
    .param p7, "language"    # I

    .line 797
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p7

    const-string v5, "Implausible EncodeException "

    const-string v6, "Implausible UnsupportedEncodingException "

    const-string v0, "SmsMessage: get deliver pdu"

    const-string v7, "MtkSmsMessage"

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    if-eqz v2, :cond_109

    if-nez v1, :cond_1c

    move-object/from16 v13, p0

    const/4 v5, 0x0

    goto/16 :goto_10c

    .line 803
    :cond_1c
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;-><init>()V

    move-object v9, v0

    .line 805
    .local v9, "ret":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SmsMessage: UDHI = "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v3, :cond_33

    move v12, v10

    goto :goto_34

    :cond_33
    move v12, v11

    :goto_34
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    if-eqz v3, :cond_44

    const/16 v0, 0x40

    goto :goto_45

    :cond_44
    move v0, v11

    :goto_45
    or-int/2addr v0, v11

    int-to-byte v12, v0

    .line 808
    .local v12, "mtiByte":B
    move-object/from16 v13, p0

    invoke-static {v13, v1, v12, v9}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getDeliverPduHead(Ljava/lang/String;Ljava/lang/String;BLcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;)Ljava/io/ByteArrayOutputStream;

    move-result-object v14

    .line 812
    .local v14, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez p6, :cond_52

    .line 814
    const/4 v0, 0x1

    move v15, v0

    .end local p6    # "encoding":I
    .local v0, "encoding":I
    goto :goto_54

    .line 812
    .end local v0    # "encoding":I
    .restart local p6    # "encoding":I
    :cond_52
    move/from16 v15, p6

    .line 817
    .end local p6    # "encoding":I
    .local v15, "encoding":I
    :goto_54
    :try_start_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Get SubmitPdu with Lang "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    if-ne v15, v10, :cond_7b

    .line 820
    invoke-static {v2, v3, v11, v11}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .local v0, "userData":[B
    goto :goto_a6

    .line 821
    .end local v0    # "userData":[B
    :cond_7b
    if-lez v4, :cond_a1

    const/4 v0, 0x3

    if-eq v15, v0, :cond_a1

    .line 822
    const/16 v0, 0xc

    if-ne v15, v0, :cond_89

    .line 825
    invoke-static {v2, v3, v11, v4}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_9f

    .line 827
    .end local v0    # "userData":[B
    :cond_89
    const/16 v0, 0xb

    if-ne v15, v0, :cond_92

    .line 830
    invoke-static {v2, v3, v4, v11}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_9f

    .line 832
    .end local v0    # "userData":[B
    :cond_92
    const/16 v0, 0xd

    if-ne v15, v0, :cond_9b

    .line 833
    invoke-static {v2, v3, v4, v4}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_9f

    .line 837
    .end local v0    # "userData":[B
    :cond_9b
    invoke-static {v2, v3, v11, v11}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0
    :try_end_9f
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_54 .. :try_end_9f} :catch_b7

    .line 839
    .restart local v0    # "userData":[B
    :goto_9f
    const/4 v15, 0x1

    goto :goto_a6

    .line 842
    .end local v0    # "userData":[B
    :cond_a1
    :try_start_a1
    invoke-static/range {p2 .. p3}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_a5
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_a1 .. :try_end_a5} :catch_af
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_a1 .. :try_end_a5} :catch_a7

    .line 853
    .restart local v0    # "userData":[B
    nop

    .line 872
    :goto_a6
    goto :goto_bf

    .line 848
    .end local v0    # "userData":[B
    :catch_a7
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 849
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_aa
    invoke-static {v7, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 852
    const/4 v5, 0x0

    return-object v5

    .line 843
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :catch_af
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 844
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v7, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b5
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_aa .. :try_end_b5} :catch_b7

    .line 847
    const/4 v5, 0x0

    return-object v5

    .line 855
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    :catch_b7
    move-exception v0

    move-object v8, v0

    .line 859
    .local v8, "ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_b9
    invoke-static/range {p2 .. p3}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_bd
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_b9 .. :try_end_bd} :catch_101
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_b9 .. :try_end_bd} :catch_f9

    .line 860
    .local v0, "userData":[B
    const/4 v15, 0x3

    .line 871
    nop

    .line 874
    .end local v8    # "ex":Lcom/android/internal/telephony/EncodeException;
    :goto_bf
    aget-byte v5, v0, v11

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xa0

    if-le v5, v6, :cond_ce

    .line 875
    const-string v5, "SmsMessage: message is too long"

    invoke-static {v7, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 876
    const/4 v5, 0x0

    return-object v5

    .line 880
    :cond_ce
    if-ne v15, v10, :cond_d4

    .line 881
    invoke-virtual {v14, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_d9

    .line 883
    :cond_d4
    const/16 v5, 0x8

    invoke-virtual {v14, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 890
    :goto_d9
    invoke-static/range {p4 .. p5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->parseSCTimestamp(J)[B

    move-result-object v5

    .line 891
    .local v5, "scts":[B
    if-eqz v5, :cond_e4

    .line 892
    array-length v6, v5

    invoke-virtual {v14, v5, v11, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_ee

    .line 894
    :cond_e4
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_e5
    const/4 v7, 0x7

    if-ge v6, v7, :cond_ee

    .line 895
    invoke-virtual {v14, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 894
    add-int/lit8 v6, v6, 0x1

    goto :goto_e5

    .line 899
    .end local v6    # "i":I
    :cond_ee
    :goto_ee
    array-length v6, v0

    invoke-virtual {v14, v0, v11, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 900
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    iput-object v6, v9, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedMessage:[B

    .line 902
    return-object v9

    .line 866
    .end local v0    # "userData":[B
    .end local v5    # "scts":[B
    .restart local v8    # "ex":Lcom/android/internal/telephony/EncodeException;
    :catch_f9
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 867
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    invoke-static {v7, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 870
    const/4 v5, 0x0

    return-object v5

    .line 861
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :catch_101
    move-exception v0

    const/4 v5, 0x0

    move-object v10, v0

    move-object v0, v10

    .line 862
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v7, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 865
    return-object v5

    .line 799
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    .end local v8    # "ex":Lcom/android/internal/telephony/EncodeException;
    .end local v9    # "ret":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    .end local v12    # "mtiByte":B
    .end local v14    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v15    # "encoding":I
    .restart local p6    # "encoding":I
    :cond_109
    move-object/from16 v13, p0

    const/4 v5, 0x0

    .line 800
    :goto_10c
    return-object v5
.end method

.method public static blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 9
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "destinationPort"    # I
    .param p3, "originalPort"    # I
    .param p4, "data"    # [B
    .param p5, "statusReportRequested"    # Z

    .line 499
    invoke-static {p2, p3}, Lcom/mediatek/internal/telephony/MtkSmsHeader;->getSubmitPduHeader(II)[B

    move-result-object v0

    .line 500
    .local v0, "smsHeaderData":[B
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MtkSmsMessage: get submit pdu originalPort = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkSmsMessage"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    if-nez v0, :cond_22

    if-eqz p3, :cond_22

    .line 502
    const/4 v1, 0x0

    return-object v1

    .line 504
    :cond_22
    if-nez p3, :cond_29

    .line 505
    invoke-static {p0, p1, p4, p5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v1

    return-object v1

    .line 508
    :cond_29
    invoke-static {p0, p1, p4, v0, p5}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[B[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 21
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "destPort"    # I
    .param p4, "statusReportRequested"    # Z

    .line 525
    invoke-static {}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getCurrentSysLanguage()I

    move-result v0

    .line 526
    .local v0, "language":I
    const/4 v1, -0x1

    .line 527
    .local v1, "singleId":I
    const/4 v2, -0x1

    .line 528
    .local v2, "lockingId":I
    const/4 v3, 0x0

    .line 529
    .local v3, "encoding":I
    new-instance v4, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    invoke-direct {v4}, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;-><init>()V

    .line 531
    .local v4, "ted":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    move-object/from16 v13, p2

    invoke-static {v13, v0, v4}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeStringWithSpecialLang(Ljava/lang/CharSequence;ILcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)Z

    move-result v5

    if-eqz v5, :cond_34

    .line 532
    iget-boolean v5, v4, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    if-eqz v5, :cond_21

    iget-boolean v5, v4, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    if-eqz v5, :cond_21

    .line 533
    const/16 v3, 0xd

    .line 534
    move v2, v0

    move v1, v0

    goto :goto_35

    .line 535
    :cond_21
    iget-boolean v5, v4, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    if-eqz v5, :cond_29

    .line 536
    const/16 v3, 0xc

    .line 537
    move v2, v0

    goto :goto_35

    .line 538
    :cond_29
    iget-boolean v5, v4, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    if-eqz v5, :cond_31

    .line 539
    const/16 v3, 0xb

    .line 540
    move v1, v0

    goto :goto_35

    .line 542
    :cond_31
    const/4 v3, 0x1

    .line 543
    const/4 v0, -0x1

    goto :goto_35

    .line 546
    :cond_34
    const/4 v3, 0x3

    .line 549
    :goto_35
    move/from16 v14, p3

    invoke-static {v14, v1, v2}, Lcom/mediatek/internal/telephony/MtkSmsHeader;->getSubmitPduHeaderWithLang(III)[B

    move-result-object v15

    .line 552
    .local v15, "smsHeaderData":[B
    const/4 v12, -0x1

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p4

    move-object v9, v15

    move v10, v3

    move v11, v0

    invoke-static/range {v5 .. v12}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v5

    return-object v5
.end method

.method public static blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 29
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "statusReportRequested"    # Z
    .param p4, "header"    # [B
    .param p5, "encoding"    # I
    .param p6, "languageTable"    # I
    .param p7, "languageShiftTable"    # I
    .param p8, "validityPeriod"    # I
    .param p9, "messageRef"    # I

    .line 1214
    move-object/from16 v1, p2

    move/from16 v2, p8

    const/4 v3, 0x0

    if-eqz v1, :cond_1a4

    if-nez p1, :cond_b

    goto/16 :goto_1a4

    .line 1218
    :cond_b
    const/4 v10, 0x1

    const-string v11, "MtkSmsMessage"

    const/4 v12, 0x0

    if-nez p5, :cond_8f

    .line 1220
    invoke-static {v1, v12}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->calculateLength(Ljava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v0

    .line 1221
    .local v0, "ted":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iget v4, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1222
    .end local p5    # "encoding":I
    .local v4, "encoding":I
    iget v5, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    .line 1223
    .end local p6    # "languageTable":I
    .local v5, "languageTable":I
    iget v6, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    .line 1225
    .end local p7    # "languageShiftTable":I
    .local v6, "languageShiftTable":I
    if-ne v4, v10, :cond_89

    if-nez v5, :cond_21

    if-eqz v6, :cond_89

    .line 1226
    :cond_21
    if-eqz p4, :cond_76

    .line 1227
    invoke-static/range {p4 .. p4}, Lcom/android/internal/telephony/SmsHeader;->fromByteArray([B)Lcom/android/internal/telephony/SmsHeader;

    move-result-object v7

    .line 1228
    .local v7, "smsHeader":Lcom/android/internal/telephony/SmsHeader;
    iget v8, v7, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    if-ne v8, v5, :cond_33

    iget v8, v7, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    if-eq v8, v6, :cond_30

    goto :goto_33

    :cond_30
    move-object/from16 v8, p4

    goto :goto_71

    .line 1230
    :cond_33
    :goto_33
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Updating language table in SMS header: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v7, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " -> "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, ", "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v13, v7, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v8}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    iput v5, v7, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    .line 1234
    iput v6, v7, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    .line 1235
    invoke-static {v7}, Lcom/android/internal/telephony/SmsHeader;->toByteArray(Lcom/android/internal/telephony/SmsHeader;)[B

    move-result-object v8

    .line 1237
    .end local v7    # "smsHeader":Lcom/android/internal/telephony/SmsHeader;
    .end local p4    # "header":[B
    .local v8, "header":[B
    :goto_71
    move v14, v4

    move v15, v5

    move v9, v6

    move-object v13, v8

    goto :goto_97

    .line 1238
    .end local v8    # "header":[B
    .restart local p4    # "header":[B
    :cond_76
    invoke-static {}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->makeSmsHeader()Lcom/android/internal/telephony/SmsHeader;

    move-result-object v7

    check-cast v7, Lcom/mediatek/internal/telephony/MtkSmsHeader;

    .line 1239
    .local v7, "smsHeader":Lcom/mediatek/internal/telephony/MtkSmsHeader;
    iput v5, v7, Lcom/mediatek/internal/telephony/MtkSmsHeader;->languageTable:I

    .line 1240
    iput v6, v7, Lcom/mediatek/internal/telephony/MtkSmsHeader;->languageShiftTable:I

    .line 1241
    invoke-static {v7}, Lcom/android/internal/telephony/SmsHeader;->toByteArray(Lcom/android/internal/telephony/SmsHeader;)[B

    move-result-object v8

    move v14, v4

    move v15, v5

    move v9, v6

    move-object v13, v8

    .end local p4    # "header":[B
    .restart local v8    # "header":[B
    goto :goto_97

    .line 1246
    .end local v0    # "ted":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v7    # "smsHeader":Lcom/mediatek/internal/telephony/MtkSmsHeader;
    .end local v8    # "header":[B
    .restart local p4    # "header":[B
    :cond_89
    move-object/from16 v13, p4

    move v14, v4

    move v15, v5

    move v9, v6

    goto :goto_97

    .line 1218
    .end local v4    # "encoding":I
    .end local v5    # "languageTable":I
    .end local v6    # "languageShiftTable":I
    .restart local p5    # "encoding":I
    .restart local p6    # "languageTable":I
    .restart local p7    # "languageShiftTable":I
    :cond_8f
    move-object/from16 v13, p4

    move/from16 v14, p5

    move/from16 v15, p6

    move/from16 v9, p7

    .line 1246
    .end local p4    # "header":[B
    .end local p5    # "encoding":I
    .end local p6    # "languageTable":I
    .end local p7    # "languageShiftTable":I
    .local v9, "languageShiftTable":I
    .local v13, "header":[B
    .local v14, "encoding":I
    .local v15, "languageTable":I
    :goto_97
    new-instance v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    invoke-direct {v0}, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;-><init>()V

    move-object v8, v0

    .line 1248
    .local v8, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    const/4 v0, 0x0

    .line 1249
    .local v0, "validityPeriodFormat":I
    const/4 v4, -0x1

    .line 1253
    .local v4, "relativeValidityPeriod":I
    invoke-static/range {p8 .. p8}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getRelativeValidityPeriod(I)I

    move-result v5

    move v7, v5

    .end local v4    # "relativeValidityPeriod":I
    .local v7, "relativeValidityPeriod":I
    if-ltz v5, :cond_a9

    .line 1254
    const/4 v0, 0x2

    move v6, v0

    goto :goto_aa

    .line 1253
    :cond_a9
    move v6, v0

    .line 1257
    .end local v0    # "validityPeriodFormat":I
    .local v6, "validityPeriodFormat":I
    :goto_aa
    shl-int/lit8 v0, v6, 0x3

    or-int/2addr v0, v10

    .line 1258
    if-eqz v13, :cond_b2

    const/16 v4, 0x40

    goto :goto_b3

    :cond_b2
    move v4, v12

    :goto_b3
    or-int/2addr v0, v4

    int-to-byte v5, v0

    .line 1260
    .local v5, "mtiByte":B
    move-object/from16 v4, p0

    move/from16 v16, v5

    .end local v5    # "mtiByte":B
    .local v16, "mtiByte":B
    move-object/from16 v5, p1

    move/from16 v17, v6

    .end local v6    # "validityPeriodFormat":I
    .local v17, "validityPeriodFormat":I
    move/from16 v6, v16

    move/from16 v18, v7

    .end local v7    # "relativeValidityPeriod":I
    .local v18, "relativeValidityPeriod":I
    move/from16 v7, p3

    move-object/from16 p4, v8

    .end local v8    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .local p4, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    move v12, v9

    .end local v9    # "languageShiftTable":I
    .local v12, "languageShiftTable":I
    move/from16 v9, p9

    invoke-static/range {v4 .. v9}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduHead(Ljava/lang/String;Ljava/lang/String;BZLcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;I)Ljava/io/ByteArrayOutputStream;

    move-result-object v4

    .line 1263
    .local v4, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez v4, :cond_cf

    .line 1264
    return-object v3

    .line 1270
    :cond_cf
    const-string v5, "Implausible EncodeException "

    const-string v6, "Implausible UnsupportedEncodingException "

    if-ne v14, v10, :cond_dc

    .line 1271
    :try_start_d5
    invoke-static {v1, v13, v15, v12}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0
    :try_end_d9
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_d5 .. :try_end_d9} :catch_da

    .local v0, "userData":[B
    goto :goto_e1

    .line 1288
    .end local v0    # "userData":[B
    :catch_da
    move-exception v0

    goto :goto_f0

    .line 1275
    :cond_dc
    :try_start_dc
    invoke-static {v1, v13}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_e0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_dc .. :try_end_e0} :catch_e9
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_dc .. :try_end_e0} :catch_e2

    .line 1286
    .restart local v0    # "userData":[B
    nop

    .line 1305
    :goto_e1
    goto :goto_f7

    .line 1281
    .end local v0    # "userData":[B
    :catch_e2
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 1282
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_e5
    invoke-static {v11, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1285
    return-object v3

    .line 1276
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :catch_e9
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 1277
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v11, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ef
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_e5 .. :try_end_ef} :catch_da

    .line 1280
    return-object v3

    .line 1288
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    :goto_f0
    move-object v7, v0

    .line 1292
    .local v7, "ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_f1
    invoke-static {v1, v13}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_f5
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_f1 .. :try_end_f5} :catch_197
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_f1 .. :try_end_f5} :catch_18a

    .line 1293
    .local v0, "userData":[B
    const/4 v14, 0x3

    .line 1304
    nop

    .line 1307
    .end local v7    # "ex":Lcom/android/internal/telephony/EncodeException;
    :goto_f7
    const-string v5, "Message too long ("

    const/16 v6, 0xff

    if-ne v14, v10, :cond_127

    .line 1308
    const/4 v7, 0x0

    aget-byte v8, v0, v7

    and-int/2addr v8, v6

    const/16 v9, 0xa0

    if-le v8, v9, :cond_123

    .line 1311
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-byte v7, v0, v7

    and-int/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " septets)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v11, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1313
    return-object v3

    .line 1323
    :cond_123
    invoke-virtual {v4, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_152

    .line 1325
    :cond_127
    const/4 v7, 0x0

    aget-byte v8, v0, v7

    and-int/2addr v8, v6

    const/16 v9, 0x8c

    if-le v8, v9, :cond_14d

    .line 1328
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-byte v7, v0, v7

    and-int/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " bytes)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v11, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    return-object v3

    .line 1334
    :cond_14d
    const/16 v3, 0x8

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1337
    :goto_152
    if-ltz v2, :cond_16f

    if-gt v2, v6, :cond_16f

    .line 1338
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "write validity period into pdu: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1339
    invoke-virtual {v4, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1343
    :cond_16f
    const/4 v3, 0x2

    move/from16 v8, v17

    .end local v17    # "validityPeriodFormat":I
    .local v8, "validityPeriodFormat":I
    if-ne v8, v3, :cond_17a

    .line 1345
    move/from16 v9, v18

    .end local v18    # "relativeValidityPeriod":I
    .local v9, "relativeValidityPeriod":I
    invoke-virtual {v4, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_17c

    .line 1343
    .end local v9    # "relativeValidityPeriod":I
    .restart local v18    # "relativeValidityPeriod":I
    :cond_17a
    move/from16 v9, v18

    .line 1348
    .end local v18    # "relativeValidityPeriod":I
    .restart local v9    # "relativeValidityPeriod":I
    :goto_17c
    array-length v3, v0

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1349
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    move-object/from16 v10, p4

    .end local p4    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .local v10, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    iput-object v3, v10, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 1350
    return-object v10

    .line 1299
    .end local v0    # "userData":[B
    .end local v8    # "validityPeriodFormat":I
    .end local v9    # "relativeValidityPeriod":I
    .end local v10    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v7    # "ex":Lcom/android/internal/telephony/EncodeException;
    .restart local v17    # "validityPeriodFormat":I
    .restart local v18    # "relativeValidityPeriod":I
    .restart local p4    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    :catch_18a
    move-exception v0

    move-object/from16 v10, p4

    move/from16 v8, v17

    move/from16 v9, v18

    move-object v6, v0

    .end local v17    # "validityPeriodFormat":I
    .end local v18    # "relativeValidityPeriod":I
    .end local p4    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v8    # "validityPeriodFormat":I
    .restart local v9    # "relativeValidityPeriod":I
    .restart local v10    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    move-object v0, v6

    .line 1300
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    invoke-static {v11, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1303
    return-object v3

    .line 1294
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    .end local v8    # "validityPeriodFormat":I
    .end local v9    # "relativeValidityPeriod":I
    .end local v10    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v17    # "validityPeriodFormat":I
    .restart local v18    # "relativeValidityPeriod":I
    .restart local p4    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    :catch_197
    move-exception v0

    move-object/from16 v10, p4

    move/from16 v8, v17

    move/from16 v9, v18

    move-object v5, v0

    .end local v17    # "validityPeriodFormat":I
    .end local v18    # "relativeValidityPeriod":I
    .end local p4    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v8    # "validityPeriodFormat":I
    .restart local v9    # "relativeValidityPeriod":I
    .restart local v10    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    move-object v0, v5

    .line 1295
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v11, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1298
    return-object v3

    .line 1215
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    .end local v4    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v7    # "ex":Lcom/android/internal/telephony/EncodeException;
    .end local v8    # "validityPeriodFormat":I
    .end local v9    # "relativeValidityPeriod":I
    .end local v10    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .end local v12    # "languageShiftTable":I
    .end local v13    # "header":[B
    .end local v14    # "encoding":I
    .end local v15    # "languageTable":I
    .end local v16    # "mtiByte":B
    .local p4, "header":[B
    .restart local p5    # "encoding":I
    .restart local p6    # "languageTable":I
    .restart local p7    # "languageShiftTable":I
    :cond_1a4
    :goto_1a4
    return-object v3
.end method

.method public static blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 10
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "statusReportRequested"    # Z

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get SubmitPdu for auto regist data.length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MtkSmsMessage"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    array-length v0, p2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    const/16 v4, 0x8c

    const/4 v5, 0x0

    if-le v0, v4, :cond_43

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data length is too long,SMS data.length = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v3, p2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    return-object v5

    .line 628
    :cond_43
    new-instance v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    invoke-direct {v0}, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;-><init>()V

    .line 629
    .local v0, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    invoke-static {p0, p1, v3, p3, v0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduHead(Ljava/lang/String;Ljava/lang/String;BZLcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;)Ljava/io/ByteArrayOutputStream;

    move-result-object v1

    .line 632
    .local v1, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez v1, :cond_4f

    .line 633
    return-object v5

    .line 638
    :cond_4f
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 641
    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 644
    const/4 v2, 0x0

    array-length v3, p2

    invoke-virtual {v1, p2, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 646
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    iput-object v2, v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 647
    return-object v0
.end method

.method public static blacklist getSubmitPdu(Ljava/lang/String;Ljava/lang/String;[B[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 9
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "smsHeaderData"    # [B
    .param p4, "statusReportRequested"    # Z

    .line 572
    array-length v0, p2

    array-length v1, p3

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x8c

    if-le v0, v2, :cond_2d

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SMS data message may only contain "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v3, p3

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bytes"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MtkSmsMessage"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    return-object v1

    .line 578
    :cond_2d
    new-instance v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    invoke-direct {v0}, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;-><init>()V

    .line 579
    .local v0, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    const/16 v2, 0x41

    invoke-static {p0, p1, v2, p4, v0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduHead(Ljava/lang/String;Ljava/lang/String;BZLcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;)Ljava/io/ByteArrayOutputStream;

    move-result-object v2

    .line 583
    .local v2, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez v2, :cond_3b

    .line 584
    return-object v1

    .line 588
    :cond_3b
    const/4 v1, 0x4

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 593
    array-length v1, p2

    array-length v3, p3

    add-int/2addr v1, v3

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 596
    array-length v1, p3

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 597
    array-length v1, p3

    const/4 v3, 0x0

    invoke-virtual {v2, p3, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 600
    array-length v1, p2

    invoke-virtual {v2, p2, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 602
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 603
    return-object v0
.end method

.method public static blacklist getSubmitPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .registers 25
    .param p0, "scAddress"    # Ljava/lang/String;
    .param p1, "destinationAddress"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "statusReportRequested"    # Z
    .param p4, "header"    # [B
    .param p5, "encoding"    # I
    .param p6, "language"    # I
    .param p7, "validityPeriod"    # I

    .line 665
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p6

    const-string v5, "Implausible EncodeException "

    const-string v6, "Implausible UnsupportedEncodingException "

    const-string v0, "SmsMessage: get submit pdu with Lang"

    const-string v7, "MtkSmsMessage"

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    const/4 v8, 0x0

    if-eqz v2, :cond_106

    if-nez v1, :cond_1f

    move-object/from16 v15, p0

    move/from16 v13, p3

    move-object v5, v8

    goto/16 :goto_10b

    .line 671
    :cond_1f
    new-instance v0, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    invoke-direct {v0}, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;-><init>()V

    move-object v9, v0

    .line 673
    .local v9, "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    const/4 v0, 0x0

    .line 674
    .local v0, "validityPeriodFormat":I
    const/4 v10, -0x1

    .line 678
    .local v10, "relativeValidityPeriod":I
    invoke-static/range {p7 .. p7}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getRelativeValidityPeriod(I)I

    move-result v11

    move v10, v11

    if-ltz v11, :cond_31

    .line 679
    const/4 v0, 0x2

    move v11, v0

    goto :goto_32

    .line 678
    :cond_31
    move v11, v0

    .line 682
    .end local v0    # "validityPeriodFormat":I
    .local v11, "validityPeriodFormat":I
    :goto_32
    shl-int/lit8 v0, v11, 0x3

    const/4 v12, 0x1

    or-int/2addr v0, v12

    .line 683
    if-eqz v3, :cond_3b

    const/16 v14, 0x40

    goto :goto_3c

    :cond_3b
    const/4 v14, 0x0

    :goto_3c
    or-int/2addr v0, v14

    int-to-byte v14, v0

    .line 685
    .local v14, "mtiByte":B
    move-object/from16 v15, p0

    move/from16 v13, p3

    invoke-static {v15, v1, v14, v13, v9}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduHead(Ljava/lang/String;Ljava/lang/String;BZLcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;)Ljava/io/ByteArrayOutputStream;

    move-result-object v12

    .line 688
    .local v12, "bo":Ljava/io/ByteArrayOutputStream;
    if-nez v12, :cond_49

    .line 689
    return-object v8

    .line 694
    :cond_49
    if-nez p5, :cond_4e

    .line 696
    const/4 v0, 0x1

    move v8, v0

    .end local p5    # "encoding":I
    .local v0, "encoding":I
    goto :goto_50

    .line 694
    .end local v0    # "encoding":I
    .restart local p5    # "encoding":I
    :cond_4e
    move/from16 v8, p5

    .line 699
    .end local p5    # "encoding":I
    .local v8, "encoding":I
    :goto_50
    :try_start_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Get SubmitPdu with Lang "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    const/4 v1, 0x1

    if-ne v8, v1, :cond_79

    .line 702
    const/4 v1, 0x0

    invoke-static {v2, v3, v1, v1}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .local v0, "userData":[B
    goto :goto_a7

    .line 703
    .end local v0    # "userData":[B
    :cond_79
    if-lez v4, :cond_a2

    const/4 v0, 0x3

    if-eq v8, v0, :cond_a2

    .line 704
    const/16 v0, 0xc

    if-ne v8, v0, :cond_88

    .line 707
    const/4 v1, 0x0

    invoke-static {v2, v3, v1, v4}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_a0

    .line 709
    .end local v0    # "userData":[B
    :cond_88
    const/4 v1, 0x0

    const/16 v0, 0xb

    if-ne v8, v0, :cond_92

    .line 712
    invoke-static {v2, v3, v4, v1}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_a0

    .line 714
    .end local v0    # "userData":[B
    :cond_92
    const/16 v0, 0xd

    if-ne v8, v0, :cond_9b

    .line 715
    invoke-static {v2, v3, v4, v4}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0

    .restart local v0    # "userData":[B
    goto :goto_a0

    .line 719
    .end local v0    # "userData":[B
    :cond_9b
    const/4 v1, 0x0

    invoke-static {v2, v3, v1, v1}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPackedWithHeader(Ljava/lang/String;[BII)[B

    move-result-object v0
    :try_end_a0
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_50 .. :try_end_a0} :catch_b8

    .line 721
    .restart local v0    # "userData":[B
    :goto_a0
    const/4 v8, 0x1

    goto :goto_a7

    .line 724
    .end local v0    # "userData":[B
    :cond_a2
    :try_start_a2
    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_a6
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_a2 .. :try_end_a6} :catch_b0
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_a2 .. :try_end_a6} :catch_a8

    .line 735
    .restart local v0    # "userData":[B
    nop

    .line 754
    :goto_a7
    goto :goto_c0

    .line 730
    .end local v0    # "userData":[B
    :catch_a8
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 731
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_ab
    invoke-static {v7, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 734
    const/4 v1, 0x0

    return-object v1

    .line 725
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :catch_b0
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 726
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v7, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b6
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_ab .. :try_end_b6} :catch_b8

    .line 729
    const/4 v1, 0x0

    return-object v1

    .line 737
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    :catch_b8
    move-exception v0

    move-object v1, v0

    .line 741
    .local v1, "ex":Lcom/android/internal/telephony/EncodeException;
    :try_start_ba
    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->encodeUCS2(Ljava/lang/String;[B)[B

    move-result-object v0
    :try_end_be
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_ba .. :try_end_be} :catch_fc
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_ba .. :try_end_be} :catch_f4

    .line 742
    .local v0, "userData":[B
    const/4 v8, 0x3

    .line 753
    nop

    .line 756
    .end local v1    # "ex":Lcom/android/internal/telephony/EncodeException;
    :goto_c0
    const/4 v1, 0x1

    if-ne v8, v1, :cond_d2

    .line 757
    const/4 v1, 0x0

    aget-byte v5, v0, v1

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xa0

    if-le v5, v6, :cond_ce

    .line 759
    const/4 v5, 0x0

    return-object v5

    .line 769
    :cond_ce
    invoke-virtual {v12, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_e2

    .line 771
    :cond_d2
    const/4 v1, 0x0

    const/4 v5, 0x0

    aget-byte v6, v0, v1

    and-int/lit16 v1, v6, 0xff

    const/16 v6, 0x8c

    if-le v1, v6, :cond_dd

    .line 773
    return-object v5

    .line 780
    :cond_dd
    const/16 v1, 0x8

    invoke-virtual {v12, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 785
    :goto_e2
    const/4 v1, 0x2

    if-ne v11, v1, :cond_e8

    .line 787
    invoke-virtual {v12, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 790
    :cond_e8
    array-length v1, v0

    const/4 v5, 0x0

    invoke-virtual {v12, v0, v5, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 791
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    iput-object v1, v9, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 792
    return-object v9

    .line 748
    .end local v0    # "userData":[B
    .restart local v1    # "ex":Lcom/android/internal/telephony/EncodeException;
    :catch_f4
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 749
    .local v0, "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    invoke-static {v7, v5, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 752
    const/4 v5, 0x0

    return-object v5

    .line 743
    .end local v0    # "ucs2Ex":Lcom/android/internal/telephony/EncodeException;
    :catch_fc
    move-exception v0

    const/4 v5, 0x0

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    .line 744
    .local v0, "uex":Ljava/io/UnsupportedEncodingException;
    invoke-static {v7, v6, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 747
    return-object v5

    .line 667
    .end local v0    # "uex":Ljava/io/UnsupportedEncodingException;
    .end local v1    # "ex":Lcom/android/internal/telephony/EncodeException;
    .end local v8    # "encoding":I
    .end local v9    # "ret":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .end local v10    # "relativeValidityPeriod":I
    .end local v11    # "validityPeriodFormat":I
    .end local v12    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v14    # "mtiByte":B
    .restart local p5    # "encoding":I
    :cond_106
    move-object/from16 v15, p0

    move/from16 v13, p3

    move-object v5, v8

    .line 668
    :goto_10b
    return-object v5
.end method

.method private static blacklist intToGsmBCDByte(I)B
    .registers 5
    .param p0, "value"    # I

    .line 922
    const-string v0, "MtkSmsMessage"

    if-gez p0, :cond_1c

    .line 923
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[time invalid value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    const/4 v0, 0x0

    return v0

    .line 926
    :cond_1c
    rem-int/lit8 p0, p0, 0x64

    .line 927
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[time value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    div-int/lit8 v1, p0, 0xa

    and-int/lit8 v1, v1, 0xf

    rem-int/lit8 v2, p0, 0xa

    shl-int/lit8 v2, v2, 0x4

    and-int/lit16 v2, v2, 0xf0

    or-int/2addr v1, v2

    int-to-byte v1, v1

    .line 931
    .local v1, "b":B
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[time bcd value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    return v1
.end method

.method private static blacklist parseSCTimestamp(J)[B
    .registers 7
    .param p0, "millis"    # J

    .line 906
    new-instance v0, Landroid/text/format/Time;

    const-string v1, "UTC"

    invoke-direct {v0, v1}, Landroid/text/format/Time;-><init>(Ljava/lang/String;)V

    .line 907
    .local v0, "t":Landroid/text/format/Time;
    invoke-virtual {v0, p0, p1}, Landroid/text/format/Time;->set(J)V

    .line 909
    const/4 v1, 0x7

    new-array v1, v1, [B

    .line 910
    .local v1, "scts":[B
    iget v2, v0, Landroid/text/format/Time;->year:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    .line 911
    iget v2, v0, Landroid/text/format/Time;->month:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    aput-byte v2, v1, v4

    .line 912
    iget v2, v0, Landroid/text/format/Time;->monthDay:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    const/4 v4, 0x2

    aput-byte v2, v1, v4

    .line 913
    iget v2, v0, Landroid/text/format/Time;->hour:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    const/4 v4, 0x3

    aput-byte v2, v1, v4

    .line 914
    iget v2, v0, Landroid/text/format/Time;->minute:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    const/4 v4, 0x4

    aput-byte v2, v1, v4

    .line 915
    iget v2, v0, Landroid/text/format/Time;->second:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v2

    const/4 v4, 0x5

    aput-byte v2, v1, v4

    .line 916
    const/4 v2, 0x6

    invoke-static {v3}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->intToGsmBCDByte(I)B

    move-result v3

    aput-byte v3, v1, v2

    .line 918
    return-object v1
.end method


# virtual methods
.method public blacklist getDestinationAddress()Ljava/lang/String;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDestinationAddress:Ljava/lang/String;

    if-nez v0, :cond_6

    .line 194
    const/4 v0, 0x0

    return-object v0

    .line 197
    :cond_6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDestinationAddress:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getEncodingType()I
    .registers 2

    .line 1362
    iget v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mEncodingType:I

    return v0
.end method

.method protected blacklist parseSmsStatusReport(Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;I)V
    .registers 4
    .param p1, "p"    # Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;
    .param p2, "firstByte"    # I

    .line 208
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/gsm/SmsMessage;->parseSmsStatusReport(Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;I)V

    .line 210
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    .line 211
    return-void
.end method

.method protected blacklist parseSmsSubmit(Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;I)V
    .registers 4
    .param p1, "p"    # Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;
    .param p2, "firstByte"    # I

    .line 221
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/gsm/SmsMessage;->parseSmsSubmit(Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;I)V

    .line 224
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mRecipientAddress:Lcom/android/internal/telephony/SmsAddress;

    if-eqz v0, :cond_f

    .line 225
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mRecipientAddress:Lcom/android/internal/telephony/SmsAddress;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SmsAddress;->getAddressString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDestinationAddress:Ljava/lang/String;

    .line 227
    :cond_f
    return-void
.end method

.method protected blacklist parseUserData(Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;Z)V
    .registers 19
    .param p1, "p"    # Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;
    .param p2, "hasUserDataHeader"    # Z

    .line 238
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    .line 239
    .local v3, "hasMessageClass":Z
    const/4 v4, 0x0

    .line 241
    .local v4, "userDataCompressed":Z
    const/4 v5, 0x0

    .line 244
    .local v5, "encodingType":I
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    const/16 v7, 0x80

    and-int/2addr v6, v7

    const-string v8, " Dont store = "

    const v9, 0x1110233

    const/16 v10, 0xd0

    const/16 v11, 0xe0

    const-string v12, "MtkSmsMessage"

    const/16 v13, 0xf0

    const/4 v14, 0x1

    if-nez v6, :cond_88

    .line 245
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_26

    move v6, v14

    goto :goto_27

    :cond_26
    const/4 v6, 0x0

    :goto_27
    move v4, v6

    .line 246
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_30

    move v6, v14

    goto :goto_31

    :cond_30
    const/4 v6, 0x0

    :goto_31
    move v3, v6

    .line 248
    if-eqz v4, :cond_50

    .line 249
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "4 - Unsupported SMS data coding scheme (compression) "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_172

    .line 252
    :cond_50
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    shr-int/lit8 v6, v6, 0x2

    and-int/lit8 v6, v6, 0x3

    packed-switch v6, :pswitch_data_2b0

    goto :goto_86

    .line 258
    :pswitch_5a
    const/4 v5, 0x3

    .line 259
    goto :goto_86

    .line 264
    :pswitch_5c
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v6

    .line 265
    .local v6, "r":Landroid/content/res/Resources;
    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v15

    if-eqz v15, :cond_68

    .line 267
    const/4 v5, 0x2

    .line 268
    goto :goto_86

    .line 272
    .end local v6    # "r":Landroid/content/res/Resources;
    :cond_68
    :pswitch_68
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "1 - Unsupported SMS data coding scheme "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    const/4 v5, 0x2

    goto :goto_86

    .line 254
    :pswitch_84
    const/4 v5, 0x1

    .line 255
    nop

    .line 275
    :goto_86
    goto/16 :goto_172

    .line 278
    :cond_88
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v13

    if-ne v6, v13, :cond_9b

    .line 279
    const/4 v3, 0x1

    .line 280
    const/4 v4, 0x0

    .line 282
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v6, v6, 0x4

    if-nez v6, :cond_98

    .line 284
    const/4 v5, 0x1

    goto/16 :goto_172

    .line 287
    :cond_98
    const/4 v5, 0x2

    goto/16 :goto_172

    .line 289
    :cond_9b
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v13

    const/16 v15, 0xc0

    if-eq v6, v15, :cond_f3

    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v13

    if-eq v6, v10, :cond_f3

    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v13

    if-ne v6, v11, :cond_ad

    goto :goto_f3

    .line 330
    :cond_ad
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v15

    if-ne v6, v7, :cond_d7

    .line 333
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    const/16 v15, 0x84

    if-ne v6, v15, :cond_bb

    .line 335
    const/4 v5, 0x4

    goto/16 :goto_172

    .line 337
    :cond_bb
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "5 - Unsupported SMS data coding scheme "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_172

    .line 341
    :cond_d7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "3 - Unsupported SMS data coding scheme "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_172

    .line 298
    :cond_f3
    :goto_f3
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v6, v13

    if-ne v6, v11, :cond_fa

    .line 299
    const/4 v5, 0x3

    goto :goto_fb

    .line 301
    :cond_fa
    const/4 v5, 0x1

    .line 304
    :goto_fb
    const/4 v4, 0x0

    .line 305
    iget v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    const/16 v9, 0x8

    and-int/2addr v6, v9

    if-ne v6, v9, :cond_105

    move v6, v14

    goto :goto_106

    :cond_105
    const/4 v6, 0x0

    .line 309
    .local v6, "active":Z
    :goto_106
    iget v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v9, v9, 0x3

    if-nez v9, :cond_154

    .line 310
    iput-boolean v14, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mIsMwi:Z

    .line 311
    iput-boolean v6, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiSense:Z

    .line 312
    iget v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v9, v13

    if-ne v9, v15, :cond_117

    move v9, v14

    goto :goto_118

    :cond_117
    const/4 v9, 0x0

    :goto_118
    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    .line 315
    if-ne v6, v14, :cond_120

    .line 316
    const/4 v9, -0x1

    iput v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    goto :goto_123

    .line 318
    :cond_120
    const/4 v9, 0x0

    iput v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    .line 321
    :goto_123
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "MWI in DCS for Vmail. DCS = "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-boolean v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, " vmail count = "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_171

    .line 326
    :cond_154
    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mIsMwi:Z

    .line 327
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "MWI in DCS for fax/email/other: "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    .end local v6    # "active":Z
    :goto_171
    nop

    .line 346
    :goto_172
    if-ne v5, v14, :cond_176

    move v6, v14

    goto :goto_177

    :cond_176
    const/4 v6, 0x0

    :goto_177
    invoke-virtual {v1, v2, v6}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->constructUserData(ZZ)I

    move-result v6

    .line 348
    .local v6, "count":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserData()[B

    move-result-object v9

    iput-object v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserData:[B

    .line 349
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserDataHeader()Lcom/android/internal/telephony/SmsHeader;

    move-result-object v9

    iput-object v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserDataHeader:Lcom/android/internal/telephony/SmsHeader;

    .line 353
    iput v5, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mEncodingType:I

    .line 364
    if-eqz v2, :cond_240

    iget-object v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserDataHeader:Lcom/android/internal/telephony/SmsHeader;

    iget-object v9, v9, Lcom/android/internal/telephony/SmsHeader;->specialSmsMsgList:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-eqz v9, :cond_240

    .line 365
    iget-object v9, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserDataHeader:Lcom/android/internal/telephony/SmsHeader;

    iget-object v9, v9, Lcom/android/internal/telephony/SmsHeader;->specialSmsMsgList:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_19d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_240

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/internal/telephony/SmsHeader$SpecialSmsMsg;

    .line 366
    .local v15, "msg":Lcom/android/internal/telephony/SmsHeader$SpecialSmsMsg;
    iget v11, v15, Lcom/android/internal/telephony/SmsHeader$SpecialSmsMsg;->msgIndType:I

    and-int/lit16 v11, v11, 0xff

    .line 373
    .local v11, "msgInd":I
    if-eqz v11, :cond_1cb

    if-ne v11, v7, :cond_1b2

    goto :goto_1cb

    .line 419
    :cond_1b2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "TP_UDH fax/email/extended msg/multisubscriber profile. Msg Ind = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v13, 0xf0

    goto :goto_238

    .line 374
    :cond_1cb
    :goto_1cb
    iput-boolean v14, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mIsMwi:Z

    .line 375
    if-ne v11, v7, :cond_1d7

    .line 377
    const/4 v10, 0x0

    iput-boolean v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    const/16 v7, 0xe0

    const/16 v13, 0xf0

    goto :goto_1fb

    .line 378
    :cond_1d7
    iget-boolean v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    if-nez v10, :cond_1f7

    .line 386
    iget v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    const/16 v13, 0xf0

    and-int/2addr v10, v13

    const/16 v7, 0xd0

    if-eq v10, v7, :cond_1ec

    iget v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/2addr v10, v13

    const/16 v7, 0xe0

    if-ne v10, v7, :cond_1f4

    goto :goto_1ee

    :cond_1ec
    const/16 v7, 0xe0

    :goto_1ee
    iget v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v10, v10, 0x3

    if-eqz v10, :cond_1fb

    .line 392
    :cond_1f4
    iput-boolean v14, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    goto :goto_1fb

    .line 378
    :cond_1f7
    const/16 v7, 0xe0

    const/16 v13, 0xf0

    .line 396
    :cond_1fb
    :goto_1fb
    iget v10, v15, Lcom/android/internal/telephony/SmsHeader$SpecialSmsMsg;->msgCount:I

    and-int/lit16 v10, v10, 0xff

    iput v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    .line 404
    iget v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    if-lez v10, :cond_209

    .line 405
    iput-boolean v14, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiSense:Z

    const/4 v10, 0x0

    goto :goto_20c

    .line 407
    :cond_209
    const/4 v10, 0x0

    iput-boolean v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiSense:Z

    .line 409
    :goto_20c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "MWI in TP-UDH for Vmail. Msg Ind = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMwiDontStore:Z

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " Vmail count = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v10, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mVoiceMailCount:I

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    .end local v11    # "msgInd":I
    .end local v15    # "msg":Lcom/android/internal/telephony/SmsHeader$SpecialSmsMsg;
    :goto_238
    const/16 v7, 0x80

    const/16 v10, 0xd0

    const/16 v11, 0xe0

    goto/16 :goto_19d

    .line 425
    :cond_240
    const/4 v7, 0x0

    packed-switch v5, :pswitch_data_2bc

    goto :goto_285

    .line 453
    :pswitch_245
    invoke-virtual {v1, v6}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserDataKSC5601(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    goto :goto_285

    .line 449
    :pswitch_24c
    invoke-virtual {v1, v6}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserDataUCS2(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    .line 450
    goto :goto_285

    .line 433
    :pswitch_253
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v8

    .line 434
    .local v8, "r":Landroid/content/res/Resources;
    const v9, 0x1110233

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    if-eqz v9, :cond_267

    .line 436
    invoke-virtual {v1, v6}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserDataGSM8bit(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    goto :goto_285

    .line 438
    :cond_267
    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    .line 440
    goto :goto_285

    .line 443
    .end local v8    # "r":Landroid/content/res/Resources;
    :pswitch_26a
    nop

    .line 444
    if-eqz v2, :cond_272

    iget-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserDataHeader:Lcom/android/internal/telephony/SmsHeader;

    iget v9, v7, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    goto :goto_273

    :cond_272
    const/4 v9, 0x0

    .line 445
    :goto_273
    if-eqz v2, :cond_27a

    iget-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mUserDataHeader:Lcom/android/internal/telephony/SmsHeader;

    iget v15, v7, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    goto :goto_27b

    :cond_27a
    const/4 v15, 0x0

    .line 443
    :goto_27b
    invoke-virtual {v1, v6, v9, v15}, Lcom/android/internal/telephony/gsm/SmsMessage$PduParser;->getUserDataGSM7Bit(III)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    .line 446
    goto :goto_285

    .line 427
    :pswitch_282
    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    .line 428
    nop

    .line 457
    :goto_285
    iget-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mMessageBody:Ljava/lang/String;

    if-eqz v7, :cond_28c

    .line 458
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->parseMessageBody()V

    .line 461
    :cond_28c
    if-nez v3, :cond_293

    .line 462
    sget-object v7, Lcom/android/internal/telephony/SmsConstants$MessageClass;->UNKNOWN:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->messageClass:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    goto :goto_2af

    .line 464
    :cond_293
    iget v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->mDataCodingScheme:I

    and-int/lit8 v7, v7, 0x3

    packed-switch v7, :pswitch_data_2ca

    goto :goto_2af

    .line 475
    :pswitch_29b
    sget-object v7, Lcom/android/internal/telephony/SmsConstants$MessageClass;->CLASS_3:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->messageClass:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    goto :goto_2af

    .line 472
    :pswitch_2a0
    sget-object v7, Lcom/android/internal/telephony/SmsConstants$MessageClass;->CLASS_2:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->messageClass:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    .line 473
    goto :goto_2af

    .line 469
    :pswitch_2a5
    sget-object v7, Lcom/android/internal/telephony/SmsConstants$MessageClass;->CLASS_1:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->messageClass:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    .line 470
    goto :goto_2af

    .line 466
    :pswitch_2aa
    sget-object v7, Lcom/android/internal/telephony/SmsConstants$MessageClass;->CLASS_0:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    iput-object v7, v0, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->messageClass:Lcom/android/internal/telephony/SmsConstants$MessageClass;

    .line 467
    nop

    .line 479
    :goto_2af
    return-void

    :pswitch_data_2b0
    .packed-switch 0x0
        :pswitch_84
        :pswitch_5c
        :pswitch_5a
        :pswitch_68
    .end packed-switch

    :pswitch_data_2bc
    .packed-switch 0x0
        :pswitch_282
        :pswitch_26a
        :pswitch_253
        :pswitch_24c
        :pswitch_245
    .end packed-switch

    :pswitch_data_2ca
    .packed-switch 0x0
        :pswitch_2aa
        :pswitch_2a5
        :pswitch_2a0
        :pswitch_29b
    .end packed-switch
.end method
