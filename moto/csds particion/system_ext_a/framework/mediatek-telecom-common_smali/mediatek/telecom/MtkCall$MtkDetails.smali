.class public Lmediatek/telecom/MtkCall$MtkDetails;
.super Ljava/lang/Object;
.source "MtkCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmediatek/telecom/MtkCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MtkDetails"
.end annotation


# static fields
.field public static final blacklist EVENT_VIDEO_RINGTONE_OPERATION:Ljava/lang/String; = "mediatek.telecom.event.CALL_EVENT_VIDEO_RINGTONE_OPERATION"

.field public static final blacklist EVENT_VIDEO_SCREEN_OPERATION:Ljava/lang/String; = "mediatek.telecom.event.CALL_EVENT_VIDEO_SCREEN_OPERATION"

.field public static final blacklist MTK_CAPABILITY_AUDIO_RINGTONE:I = 0x40000000

.field private static final blacklist MTK_CAPABILITY_BASE:I = 0x10000000

.field public static final blacklist MTK_CAPABILITY_CALL_RECORDING:I = 0x10000000

.field public static final blacklist MTK_CAPABILITY_VIDEO_RINGTONE:I = 0x20000000

.field private static final blacklist MTK_PROPERTY_BASE:I = 0x10000

.field public static final blacklist MTK_PROPERTY_CDMA:I = 0x20000

.field public static final blacklist MTK_PROPERTY_VOICE_RECORDING:I = 0x40000

.field public static final blacklist MTK_PROPERTY_VOLTE:I = 0x10000

.field public static final blacklist PROPERTY_CONFERENCE_PARTICIPANT:I = 0x200000

.field public static final blacklist PROPERTY_GTT_LOCAL:I = 0x80000

.field public static final blacklist PROPERTY_GTT_REMOTE:I = 0x100000

.field public static final blacklist PROPERTY_RTT_SUPPORT_LOCAL:I = 0x800000

.field public static final blacklist PROPERTY_RTT_SUPPORT_REMOTE:I = 0x400000


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist can(II)Z
    .registers 3
    .param p0, "capabilities"    # I
    .param p1, "capability"    # I

    .line 254
    invoke-static {p0, p1}, Landroid/telecom/Call$Details;->can(II)Z

    move-result v0

    return v0
.end method

.method public static blacklist capabilitiesToStringShort(I)Ljava/lang/String;
    .registers 3
    .param p0, "capabilities"    # I

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v1, "[Capabilities:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 113
    const-string v1, " hld"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :cond_16
    const/4 v1, 0x2

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 116
    const-string v1, " sup_hld"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_22
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 119
    const-string v1, " mrg_cnf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    :cond_2e
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 122
    const-string v1, " swp_cnf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    :cond_3b
    const/16 v1, 0x20

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 125
    const-string v1, " rsp_v_txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    :cond_48
    const/16 v1, 0x40

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 128
    const-string v1, " mut"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    :cond_55
    const/16 v1, 0x80

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 131
    const-string v1, " mng_cnf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    :cond_62
    const/16 v1, 0x100

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 134
    const-string v1, " VTlrx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    :cond_6f
    const/16 v1, 0x200

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 137
    const-string v1, " VTltx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    :cond_7c
    const/16 v1, 0x400

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 140
    const-string v1, " VTrrx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    :cond_89
    const/16 v1, 0x800

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_96

    .line 143
    const-string v1, " VTrtx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    :cond_96
    const/high16 v1, 0x400000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 146
    const-string v1, " !v2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_a3
    const/high16 v1, 0x40000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 149
    const-string v1, " spd_aud"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    :cond_b0
    const/high16 v1, 0x80000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_bd

    .line 152
    const-string v1, " a2v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    :cond_bd
    const/high16 v1, 0x100000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 155
    const-string v1, " paus_VT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    :cond_ca
    const/high16 v1, 0x800000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_d7

    .line 158
    const-string v1, " pull"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_d7
    const/high16 v1, 0x10000000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_e4

    .line 161
    const-string v1, " m_rcrd"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    :cond_e4
    const/high16 v1, 0x20000000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_f1

    .line 164
    const-string v1, " m_vt_tone"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    :cond_f1
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->can(II)Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 167
    const-string v1, " m_ar_tone"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    :cond_fe
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist deltaCapabilitiesToStringShort(II)Ljava/lang/String;
    .registers 8
    .param p0, "previousCap"    # I
    .param p1, "newCap"    # I

    .line 237
    xor-int v0, p0, p1

    .line 238
    .local v0, "xorProperties":I
    and-int v1, p1, v0

    .line 239
    .local v1, "addedProperties":I
    and-int v2, p0, v0

    .line 240
    .local v2, "removedProperties":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 241
    .local v3, "sb":Ljava/lang/StringBuilder;
    const-string v4, "Delta Properties Added: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Lmediatek/telecom/MtkCall$MtkDetails;->capabilitiesToStringShort(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 242
    const-string v5, ", Removed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2}, Lmediatek/telecom/MtkCall$MtkDetails;->capabilitiesToStringShort(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public static blacklist deltaPropertiesToStringShort(II)Ljava/lang/String;
    .registers 8
    .param p0, "previousProp"    # I
    .param p1, "newProp"    # I

    .line 227
    xor-int v0, p0, p1

    .line 228
    .local v0, "xorProperties":I
    and-int v1, p1, v0

    .line 229
    .local v1, "addedProperties":I
    and-int v2, p0, v0

    .line 230
    .local v2, "removedProperties":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 231
    .local v3, "sb":Ljava/lang/StringBuilder;
    const-string v4, "Delta Properties Added: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Lmediatek/telecom/MtkCall$MtkDetails;->propertiesToStringShort(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 232
    const-string v5, ", Removed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2}, Lmediatek/telecom/MtkCall$MtkDetails;->propertiesToStringShort(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public static blacklist hasProperty(II)Z
    .registers 3
    .param p0, "properties"    # I
    .param p1, "property"    # I

    .line 265
    invoke-static {p0, p1}, Landroid/telecom/Call$Details;->hasProperty(II)Z

    move-result v0

    return v0
.end method

.method public static blacklist propertiesToStringShort(I)Ljava/lang/String;
    .registers 3
    .param p0, "properties"    # I

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 176
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v1, "[Properties:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 178
    const-string v1, " cnf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :cond_16
    const/4 v1, 0x2

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 181
    const-string v1, " gen_cnf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    :cond_22
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 184
    const-string v1, " wifi"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    :cond_2f
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 187
    const-string v1, " HD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    :cond_3c
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 190
    const-string v1, " ecbm"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    :cond_48
    const/16 v1, 0x40

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 193
    const-string v1, " xtrnl"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    :cond_55
    const/16 v1, 0x80

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 196
    const-string v1, " priv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    :cond_62
    const/high16 v1, 0x20000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 199
    const-string v1, " m_cdma"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    :cond_6f
    const/high16 v1, 0x40000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 202
    const-string v1, " m_rcrding"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    :cond_7c
    const/high16 v1, 0x10000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 205
    const-string v1, " m_volte"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    :cond_89
    const/high16 v1, 0x80000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_96

    .line 208
    const-string v1, " m_gtt_l"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    :cond_96
    const/high16 v1, 0x100000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 211
    const-string v1, " m_gtt_r"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :cond_a3
    const/high16 v1, 0x200000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 214
    const-string v1, " m_cnf_chld"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    :cond_b0
    const/high16 v1, 0x800000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_bd

    .line 217
    const-string v1, " m_rtt_l"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    :cond_bd
    const/high16 v1, 0x400000

    invoke-static {p0, v1}, Lmediatek/telecom/MtkCall$MtkDetails;->hasProperty(II)Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 220
    const-string v1, " m_rtt_r"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    :cond_ca
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
