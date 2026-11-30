.class public Lcom/mediatek/android/mms/pdu/MtkPduParser;
.super Lcom/google/android/mms/pdu/PduParser;
.source "MtkPduParser.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkPduParser"


# direct methods
.method public constructor blacklist <init>([BZ)V
    .registers 3
    .param p1, "pduDataStream"    # [B
    .param p2, "parseContentDisposition"    # Z

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/google/android/mms/pdu/PduParser;-><init>([BZ)V

    .line 49
    return-void
.end method

.method protected static blacklist parseExtContentTypeParams(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;Ljava/lang/Integer;II)Z
    .registers 8
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p2, "length"    # Ljava/lang/Integer;
    .param p3, "param"    # I
    .param p4, "startPos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/ByteArrayInputStream;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Integer;",
            "II)Z"
        }
    .end annotation

    .line 72
    .local p1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parseExtPartHeader, param = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkPduParser"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const/4 v0, 0x0

    .line 76
    .local v0, "handled":Z
    const/4 v1, 0x0

    sparse-switch p3, :sswitch_data_6c

    .line 113
    const/4 v0, 0x0

    goto :goto_6b

    .line 90
    :sswitch_1f
    invoke-static {p0, v1}, Lcom/mediatek/android/mms/pdu/MtkPduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v1

    .line 91
    .local v1, "path":[B
    if-eqz v1, :cond_30

    if-eqz p1, :cond_30

    .line 92
    const/16 v2, 0x9d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_30
    const/4 v0, 0x1

    .line 95
    goto :goto_6b

    .line 106
    .end local v1    # "path":[B
    :sswitch_32
    invoke-static {p0, v1}, Lcom/mediatek/android/mms/pdu/MtkPduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v1

    .line 107
    .local v1, "domain":[B
    if-eqz v1, :cond_43

    if-eqz p1, :cond_43

    .line 108
    const/16 v2, 0x9c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    :cond_43
    const/4 v0, 0x1

    .line 111
    goto :goto_6b

    .line 98
    .end local v1    # "domain":[B
    :sswitch_45
    invoke-static {p0, v1}, Lcom/mediatek/android/mms/pdu/MtkPduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v1

    .line 99
    .local v1, "comment":[B
    if-eqz v1, :cond_56

    if-eqz p1, :cond_56

    .line 100
    const/16 v2, 0x9b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    :cond_56
    const/4 v0, 0x1

    .line 103
    goto :goto_6b

    .line 82
    .end local v1    # "comment":[B
    :sswitch_58
    invoke-static {p0, v1}, Lcom/mediatek/android/mms/pdu/MtkPduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v1

    .line 83
    .local v1, "fileName":[B
    if-eqz v1, :cond_69

    if-eqz p1, :cond_69

    .line 84
    const/16 v2, 0x98

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    :cond_69
    const/4 v0, 0x1

    .line 87
    nop

    .line 117
    .end local v1    # "fileName":[B
    :goto_6b
    return v0

    :sswitch_data_6c
    .sparse-switch
        0x86 -> :sswitch_58
        0x8c -> :sswitch_45
        0x8d -> :sswitch_32
        0x8f -> :sswitch_1f
        0x98 -> :sswitch_58
        0x9b -> :sswitch_45
        0x9c -> :sswitch_32
        0x9d -> :sswitch_1f
    .end sparse-switch
.end method


# virtual methods
.method protected blacklist parseExtPartHeader(Ljava/io/ByteArrayInputStream;Lcom/google/android/mms/pdu/PduPart;III)Z
    .registers 8
    .param p1, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p2, "part"    # Lcom/google/android/mms/pdu/PduPart;
    .param p3, "header"    # I
    .param p4, "startPos"    # I
    .param p5, "length"    # I

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parseExtPartHeader, header = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkPduParser"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    const/4 v0, 0x0

    packed-switch p3, :pswitch_data_28

    .line 67
    return v0

    .line 57
    :pswitch_1d
    invoke-static {p1, v0}, Lcom/mediatek/android/mms/pdu/MtkPduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 58
    .local v0, "transferEncoding":[B
    if-eqz v0, :cond_26

    .line 59
    invoke-virtual {p2, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentTransferEncoding([B)V

    .line 61
    :cond_26
    const/4 v1, 0x1

    return v1

    :pswitch_data_28
    .packed-switch 0xa7
        :pswitch_1d
    .end packed-switch
.end method
