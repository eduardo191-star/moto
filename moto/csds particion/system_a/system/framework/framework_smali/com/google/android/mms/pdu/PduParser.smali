.class public Lcom/google/android/mms/pdu/PduParser;
.super Ljava/lang/Object;
.source "PduParser.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DEBUG:Z = false

.field private static final blacklist END_STRING_FLAG:I = 0x0

.field private static final blacklist LENGTH_QUOTE:I = 0x1f

.field private static final blacklist LOCAL_LOGV:Z = false

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "PduParser"

.field private static final blacklist LONG_INTEGER_LENGTH_MAX:I = 0x8

.field private static final blacklist QUOTE:I = 0x7f

.field private static final blacklist QUOTED_STRING_FLAG:I = 0x22

.field private static final blacklist SHORT_INTEGER_MAX:I = 0x7f

.field private static final blacklist SHORT_LENGTH_MAX:I = 0x1e

.field private static final blacklist TEXT_MAX:I = 0x7f

.field private static final blacklist TEXT_MIN:I = 0x20

.field private static final blacklist THE_FIRST_PART:I = 0x0

.field private static final blacklist THE_LAST_PART:I = 0x1

.field private static final blacklist TYPE_QUOTED_STRING:I = 0x1

.field protected static final blacklist TYPE_TEXT_STRING:I = 0x0

.field private static final blacklist TYPE_TOKEN_STRING:I = 0x2

.field private static blacklist mStartParam:[B

.field private static blacklist mTypeParam:[B


# instance fields
.field private blacklist mBody:Lcom/google/android/mms/pdu/PduBody;

.field private blacklist mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

.field private final blacklist mParseContentDisposition:Z

.field private blacklist mPduDataStream:Ljava/io/ByteArrayInputStream;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 32
    nop

    .line 76
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/mms/pdu/PduParser;->mTypeParam:[B

    .line 81
    sput-object v0, Lcom/google/android/mms/pdu/PduParser;->mStartParam:[B

    return-void
.end method

.method public constructor greylist <init>([BZ)V
    .registers 4
    .param p1, "pduDataStream"    # [B
    .param p2, "parseContentDisposition"    # Z

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mPduDataStream:Ljava/io/ByteArrayInputStream;

    .line 66
    iput-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    .line 71
    iput-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    .line 103
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mPduDataStream:Ljava/io/ByteArrayInputStream;

    .line 104
    iput-boolean p2, p0, Lcom/google/android/mms/pdu/PduParser;->mParseContentDisposition:Z

    .line 105
    return-void
.end method

.method protected static blacklist checkMandatoryHeader(Lcom/google/android/mms/pdu/PduHeaders;)Z
    .registers 14
    .param p0, "headers"    # Lcom/google/android/mms/pdu/PduHeaders;

    .line 1835
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1836
    return v0

    .line 1840
    :cond_4
    const/16 v1, 0x8c

    invoke-virtual {p0, v1}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v1

    .line 1843
    .local v1, "messageType":I
    const/16 v2, 0x8d

    invoke-virtual {p0, v2}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v2

    .line 1844
    .local v2, "mmsVersion":I
    if-nez v2, :cond_13

    .line 1846
    return v0

    .line 1850
    :cond_13
    const/16 v3, 0x9b

    const/16 v4, 0x95

    const/16 v5, 0x84

    const/16 v6, 0x97

    const/16 v7, 0x8b

    const/16 v8, 0x89

    const/16 v9, 0x85

    const-wide/16 v10, -0x1

    const/16 v12, 0x98

    packed-switch v1, :pswitch_data_104

    .line 2039
    return v0

    .line 1981
    :pswitch_29
    invoke-virtual {p0, v9}, Lcom/google/android/mms/pdu/PduHeaders;->getLongInteger(I)J

    move-result-wide v4

    .line 1982
    .local v4, "roDate":J
    cmp-long v9, v10, v4

    if-nez v9, :cond_32

    .line 1983
    return v0

    .line 1987
    :cond_32
    invoke-virtual {p0, v8}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValue(I)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v8

    .line 1988
    .local v8, "roFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v8, :cond_39

    .line 1989
    return v0

    .line 1993
    :cond_39
    invoke-virtual {p0, v7}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v7

    .line 1994
    .local v7, "roMessageId":[B
    if-nez v7, :cond_40

    .line 1995
    return v0

    .line 1999
    :cond_40
    invoke-virtual {p0, v3}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v3

    .line 2000
    .local v3, "roReadStatus":I
    if-nez v3, :cond_47

    .line 2001
    return v0

    .line 2005
    :cond_47
    invoke-virtual {p0, v6}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValues(I)[Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 2006
    .local v6, "roTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v6, :cond_101

    .line 2007
    return v0

    .line 2013
    .end local v3    # "roReadStatus":I
    .end local v4    # "roDate":J
    .end local v6    # "roTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    .end local v7    # "roMessageId":[B
    .end local v8    # "roFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    :pswitch_4e
    invoke-virtual {p0, v8}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValue(I)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v4

    .line 2014
    .local v4, "rrFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v4, :cond_55

    .line 2015
    return v0

    .line 2019
    :cond_55
    invoke-virtual {p0, v7}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v5

    .line 2020
    .local v5, "rrMessageId":[B
    if-nez v5, :cond_5c

    .line 2021
    return v0

    .line 2025
    :cond_5c
    invoke-virtual {p0, v3}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v3

    .line 2026
    .local v3, "rrReadStatus":I
    if-nez v3, :cond_63

    .line 2027
    return v0

    .line 2031
    :cond_63
    invoke-virtual {p0, v6}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValues(I)[Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 2032
    .local v6, "rrTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v6, :cond_101

    .line 2033
    return v0

    .line 1947
    .end local v3    # "rrReadStatus":I
    .end local v4    # "rrFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    .end local v5    # "rrMessageId":[B
    .end local v6    # "rrTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    :pswitch_6a
    invoke-virtual {p0, v9}, Lcom/google/android/mms/pdu/PduHeaders;->getLongInteger(I)J

    move-result-wide v8

    .line 1948
    .local v8, "diDate":J
    cmp-long v3, v10, v8

    if-nez v3, :cond_73

    .line 1949
    return v0

    .line 1953
    :cond_73
    invoke-virtual {p0, v7}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v3

    .line 1954
    .local v3, "diMessageId":[B
    if-nez v3, :cond_7a

    .line 1955
    return v0

    .line 1959
    :cond_7a
    invoke-virtual {p0, v4}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v4

    .line 1960
    .local v4, "diStatus":I
    if-nez v4, :cond_81

    .line 1961
    return v0

    .line 1965
    :cond_81
    invoke-virtual {p0, v6}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValues(I)[Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v5

    .line 1966
    .local v5, "diTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v5, :cond_101

    .line 1967
    return v0

    .line 1973
    .end local v3    # "diMessageId":[B
    .end local v4    # "diStatus":I
    .end local v5    # "diTo":[Lcom/google/android/mms/pdu/EncodedStringValue;
    .end local v8    # "diDate":J
    :pswitch_88
    invoke-virtual {p0, v12}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v3

    .line 1974
    .local v3, "aiTransactionId":[B
    if-nez v3, :cond_101

    .line 1975
    return v0

    .line 1933
    .end local v3    # "aiTransactionId":[B
    :pswitch_8f
    invoke-virtual {p0, v5}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v3

    .line 1934
    .local v3, "rcContentType":[B
    if-nez v3, :cond_96

    .line 1935
    return v0

    .line 1939
    :cond_96
    invoke-virtual {p0, v9}, Lcom/google/android/mms/pdu/PduHeaders;->getLongInteger(I)J

    move-result-wide v4

    .line 1940
    .local v4, "rcDate":J
    cmp-long v6, v10, v4

    if-nez v6, :cond_101

    .line 1941
    return v0

    .line 1919
    .end local v3    # "rcContentType":[B
    .end local v4    # "rcDate":J
    :pswitch_9f
    invoke-virtual {p0, v4}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v3

    .line 1920
    .local v3, "nriStatus":I
    if-nez v3, :cond_a6

    .line 1921
    return v0

    .line 1925
    :cond_a6
    invoke-virtual {p0, v12}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v4

    .line 1926
    .local v4, "nriTransactionId":[B
    if-nez v4, :cond_101

    .line 1927
    return v0

    .line 1887
    .end local v3    # "nriStatus":I
    .end local v4    # "nriTransactionId":[B
    :pswitch_ad
    const/16 v3, 0x83

    invoke-virtual {p0, v3}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v3

    .line 1888
    .local v3, "niContentLocation":[B
    if-nez v3, :cond_b6

    .line 1889
    return v0

    .line 1893
    :cond_b6
    const/16 v4, 0x88

    invoke-virtual {p0, v4}, Lcom/google/android/mms/pdu/PduHeaders;->getLongInteger(I)J

    move-result-wide v4

    .line 1894
    .local v4, "niExpiry":J
    cmp-long v6, v10, v4

    if-nez v6, :cond_c1

    .line 1895
    return v0

    .line 1899
    :cond_c1
    const/16 v6, 0x8a

    invoke-virtual {p0, v6}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v6

    .line 1900
    .local v6, "niMessageClass":[B
    if-nez v6, :cond_ca

    .line 1901
    return v0

    .line 1905
    :cond_ca
    const/16 v7, 0x8e

    invoke-virtual {p0, v7}, Lcom/google/android/mms/pdu/PduHeaders;->getLongInteger(I)J

    move-result-wide v7

    .line 1906
    .local v7, "niMessageSize":J
    cmp-long v9, v10, v7

    if-nez v9, :cond_d5

    .line 1907
    return v0

    .line 1911
    :cond_d5
    invoke-virtual {p0, v12}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v9

    .line 1912
    .local v9, "niTransactionId":[B
    if-nez v9, :cond_101

    .line 1913
    return v0

    .line 1873
    .end local v3    # "niContentLocation":[B
    .end local v4    # "niExpiry":J
    .end local v6    # "niMessageClass":[B
    .end local v7    # "niMessageSize":J
    .end local v9    # "niTransactionId":[B
    :pswitch_dc
    const/16 v3, 0x92

    invoke-virtual {p0, v3}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v3

    .line 1874
    .local v3, "scResponseStatus":I
    if-nez v3, :cond_e5

    .line 1875
    return v0

    .line 1879
    :cond_e5
    invoke-virtual {p0, v12}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v4

    .line 1880
    .local v4, "scTransactionId":[B
    if-nez v4, :cond_101

    .line 1881
    return v0

    .line 1853
    .end local v3    # "scResponseStatus":I
    .end local v4    # "scTransactionId":[B
    :pswitch_ec
    invoke-virtual {p0, v5}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v3

    .line 1854
    .local v3, "srContentType":[B
    if-nez v3, :cond_f3

    .line 1855
    return v0

    .line 1859
    :cond_f3
    invoke-virtual {p0, v8}, Lcom/google/android/mms/pdu/PduHeaders;->getEncodedStringValue(I)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v4

    .line 1860
    .local v4, "srFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-nez v4, :cond_fa

    .line 1861
    return v0

    .line 1865
    :cond_fa
    invoke-virtual {p0, v12}, Lcom/google/android/mms/pdu/PduHeaders;->getTextString(I)[B

    move-result-object v5

    .line 1866
    .local v5, "srTransactionId":[B
    if-nez v5, :cond_101

    .line 1867
    return v0

    .line 2042
    .end local v3    # "srContentType":[B
    .end local v4    # "srFrom":Lcom/google/android/mms/pdu/EncodedStringValue;
    .end local v5    # "srTransactionId":[B
    :cond_101
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_104
    .packed-switch 0x80
        :pswitch_ec
        :pswitch_dc
        :pswitch_ad
        :pswitch_9f
        :pswitch_8f
        :pswitch_88
        :pswitch_6a
        :pswitch_4e
        :pswitch_29
    .end packed-switch
.end method

.method private static greylist checkPartPosition(Lcom/google/android/mms/pdu/PduPart;)I
    .registers 5
    .param p0, "part"    # Lcom/google/android/mms/pdu/PduPart;

    .line 1796
    nop

    .line 1797
    sget-object v0, Lcom/google/android/mms/pdu/PduParser;->mTypeParam:[B

    const/4 v1, 0x1

    if-nez v0, :cond_b

    sget-object v0, Lcom/google/android/mms/pdu/PduParser;->mStartParam:[B

    if-nez v0, :cond_b

    .line 1799
    return v1

    .line 1803
    :cond_b
    sget-object v0, Lcom/google/android/mms/pdu/PduParser;->mStartParam:[B

    const/4 v2, 0x0

    if-eqz v0, :cond_20

    .line 1804
    invoke-virtual {p0}, Lcom/google/android/mms/pdu/PduPart;->getContentId()[B

    move-result-object v0

    .line 1805
    .local v0, "contentId":[B
    if-eqz v0, :cond_1f

    .line 1806
    sget-object v3, Lcom/google/android/mms/pdu/PduParser;->mStartParam:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-ne v1, v3, :cond_1f

    .line 1807
    return v2

    .line 1812
    :cond_1f
    return v1

    .line 1816
    .end local v0    # "contentId":[B
    :cond_20
    sget-object v0, Lcom/google/android/mms/pdu/PduParser;->mTypeParam:[B

    if-eqz v0, :cond_33

    .line 1817
    invoke-virtual {p0}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v0

    .line 1818
    .local v0, "contentType":[B
    if-eqz v0, :cond_33

    .line 1819
    sget-object v3, Lcom/google/android/mms/pdu/PduParser;->mTypeParam:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-ne v1, v3, :cond_33

    .line 1820
    return v2

    .line 1825
    .end local v0    # "contentType":[B
    :cond_33
    return v1
.end method

.method protected static blacklist extractByteValue(Ljava/io/ByteArrayInputStream;)I
    .registers 3
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1235
    nop

    .line 1236
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1237
    .local v0, "temp":I
    nop

    .line 1238
    and-int/lit16 v1, v0, 0xff

    return v1
.end method

.method protected static blacklist getWapString(Ljava/io/ByteArrayInputStream;I)[B
    .registers 5
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p1, "stringType"    # I

    .line 1201
    nop

    .line 1202
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1203
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v1

    .line 1204
    .local v1, "temp":I
    nop

    .line 1205
    :goto_b
    const/4 v2, -0x1

    if-eq v2, v1, :cond_2b

    if-eqz v1, :cond_2b

    .line 1207
    const/4 v2, 0x2

    if-ne p1, v2, :cond_1d

    .line 1208
    invoke-static {v1}, Lcom/google/android/mms/pdu/PduParser;->isTokenCharacter(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1209
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_26

    .line 1212
    :cond_1d
    invoke-static {v1}, Lcom/google/android/mms/pdu/PduParser;->isText(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1213
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1217
    :cond_26
    :goto_26
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v1

    .line 1218
    goto :goto_b

    .line 1221
    :cond_2b
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-lez v2, :cond_36

    .line 1222
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2

    .line 1225
    :cond_36
    const/4 v2, 0x0

    return-object v2
.end method

.method protected static blacklist isText(I)Z
    .registers 3
    .param p0, "ch"    # I

    .line 1185
    const/16 v0, 0x20

    const/4 v1, 0x1

    if-lt p0, v0, :cond_9

    const/16 v0, 0x7e

    if-le p0, v0, :cond_11

    :cond_9
    const/16 v0, 0x80

    if-lt p0, v0, :cond_12

    const/16 v0, 0xff

    if-gt p0, v0, :cond_12

    .line 1186
    :cond_11
    return v1

    .line 1189
    :cond_12
    packed-switch p0, :pswitch_data_18

    .line 1196
    :pswitch_15
    const/4 v0, 0x0

    return v0

    .line 1193
    :pswitch_17
    return v1

    :pswitch_data_18
    .packed-switch 0x9
        :pswitch_17
        :pswitch_17
        :pswitch_15
        :pswitch_15
        :pswitch_17
    .end packed-switch
.end method

.method protected static blacklist isTokenCharacter(I)Z
    .registers 3
    .param p0, "ch"    # I

    .line 1141
    const/16 v0, 0x21

    const/4 v1, 0x0

    if-lt p0, v0, :cond_10

    const/16 v0, 0x7e

    if-le p0, v0, :cond_a

    goto :goto_10

    .line 1145
    :cond_a
    sparse-switch p0, :sswitch_data_12

    .line 1166
    const/4 v0, 0x1

    return v0

    .line 1163
    :sswitch_f
    return v1

    .line 1142
    :cond_10
    :goto_10
    return v1

    nop

    :sswitch_data_12
    .sparse-switch
        0x22 -> :sswitch_f
        0x28 -> :sswitch_f
        0x29 -> :sswitch_f
        0x2c -> :sswitch_f
        0x2f -> :sswitch_f
        0x3a -> :sswitch_f
        0x3b -> :sswitch_f
        0x3c -> :sswitch_f
        0x3d -> :sswitch_f
        0x3e -> :sswitch_f
        0x3f -> :sswitch_f
        0x40 -> :sswitch_f
        0x5b -> :sswitch_f
        0x5c -> :sswitch_f
        0x5d -> :sswitch_f
        0x7b -> :sswitch_f
        0x7d -> :sswitch_f
    .end sparse-switch
.end method

.method private static greylist log(Ljava/lang/String;)V
    .registers 1
    .param p0, "text"    # Ljava/lang/String;

    .line 958
    return-void
.end method

.method protected static greylist parseContentType(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;)[B
    .registers 13
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/ByteArrayInputStream;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)[B"
        }
    .end annotation

    .line 1549
    .local p1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    nop

    .line 1551
    const/4 v0, 0x0

    .line 1552
    .local v0, "contentType":[B
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1553
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v2

    .line 1554
    .local v2, "temp":I
    nop

    .line 1555
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1557
    and-int/lit16 v3, v2, 0xff

    .line 1559
    .local v3, "cur":I
    const/16 v4, 0x20

    const/16 v5, 0x7f

    const/4 v6, 0x0

    if-ge v3, v4, :cond_ae

    .line 1560
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    move-result v7

    .line 1561
    .local v7, "length":I
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v8

    .line 1562
    .local v8, "startPos":I
    const-string v9, "PduParser"

    if-le v7, v8, :cond_4c

    .line 1563
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "parseContentType: Invalid length "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " when available bytes are "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    sget-object v1, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    return-object v1

    .line 1567
    :cond_4c
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1568
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v2

    .line 1569
    nop

    .line 1570
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1571
    and-int/lit16 v1, v2, 0xff

    .line 1573
    .local v1, "first":I
    if-lt v1, v4, :cond_62

    if-gt v1, v5, :cond_62

    .line 1574
    invoke-static {p0, v6}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    goto :goto_7e

    .line 1575
    :cond_62
    if-le v1, v5, :cond_a0

    .line 1576
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v4

    .line 1578
    .local v4, "index":I
    sget-object v5, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_76

    .line 1579
    sget-object v5, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    goto :goto_7d

    .line 1581
    :cond_76
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1582
    invoke-static {p0, v6}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 1584
    .end local v4    # "index":I
    :goto_7d
    nop

    .line 1589
    :goto_7e
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v4

    .line 1590
    .local v4, "endPos":I
    sub-int v5, v8, v4

    sub-int v5, v7, v5

    .line 1591
    .local v5, "parameterLen":I
    if-lez v5, :cond_8f

    .line 1592
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {p0, p1, v10}, Lcom/google/android/mms/pdu/PduParser;->parseContentTypeParams(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;Ljava/lang/Integer;)V

    .line 1595
    :cond_8f
    if-gez v5, :cond_9f

    .line 1596
    const-string v10, "Corrupt MMS message"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    sget-object v9, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v6, v9, v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    return-object v6

    .line 1599
    .end local v1    # "first":I
    .end local v4    # "endPos":I
    .end local v5    # "parameterLen":I
    .end local v7    # "length":I
    .end local v8    # "startPos":I
    :cond_9f
    goto :goto_c1

    .line 1585
    .restart local v1    # "first":I
    .restart local v7    # "length":I
    .restart local v8    # "startPos":I
    :cond_a0
    const-string v4, "Corrupt content-type"

    invoke-static {v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1586
    sget-object v4, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    return-object v4

    .line 1599
    .end local v1    # "first":I
    .end local v7    # "length":I
    .end local v8    # "startPos":I
    :cond_ae
    if-gt v3, v5, :cond_b5

    .line 1600
    invoke-static {p0, v6}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    goto :goto_c1

    .line 1602
    :cond_b5
    sget-object v1, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    .line 1603
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v4

    aget-object v1, v1, v4

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 1606
    :goto_c1
    return-object v0
.end method

.method protected static blacklist parseContentTypeParams(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;Ljava/lang/Integer;)V
    .registers 15
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p2, "length"    # Ljava/lang/Integer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/ByteArrayInputStream;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 1369
    .local p1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    nop

    .line 1370
    nop

    .line 1372
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v0

    .line 1373
    .local v0, "startPos":I
    const/4 v1, 0x0

    .line 1374
    .local v1, "tempPos":I
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1375
    .local v2, "lastLen":I
    :goto_b
    const-string v3, "Corrupt Content-Type"

    const-string v4, "PduParser"

    if-lez v2, :cond_123

    .line 1376
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v5

    .line 1377
    .local v5, "param":I
    nop

    .line 1378
    add-int/lit8 v2, v2, -0x1

    .line 1380
    const/16 v6, 0x7f

    const/4 v7, 0x1

    const/4 v8, 0x0

    sparse-switch v5, :sswitch_data_12a

    .line 1510
    invoke-static {p0, p1, p2, v5, v0}, Lcom/google/android/mms/pdu/PduParser;->parseExtContentTypeParams(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;Ljava/lang/Integer;II)Z

    move-result v6

    if-ne v6, v7, :cond_115

    .line 1511
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1512
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int v4, v0, v1

    sub-int/2addr v3, v4

    move v2, v3

    .end local v2    # "lastLen":I
    .local v3, "lastLen":I
    goto/16 :goto_121

    .line 1436
    .end local v3    # "lastLen":I
    .restart local v2    # "lastLen":I
    :sswitch_33
    invoke-static {p0, v8}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v3

    .line 1437
    .local v3, "start":[B
    if-eqz v3, :cond_44

    if-eqz p1, :cond_44

    .line 1438
    const/16 v4, 0x99

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1441
    :cond_44
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1442
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int v6, v0, v1

    sub-int/2addr v4, v6

    .line 1443
    .end local v2    # "lastLen":I
    .local v4, "lastLen":I
    move v2, v4

    goto/16 :goto_121

    .line 1499
    .end local v3    # "start":[B
    .end local v4    # "lastLen":I
    .restart local v2    # "lastLen":I
    :sswitch_52
    invoke-static {p0, v8}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v3

    .line 1500
    .local v3, "name":[B
    if-eqz v3, :cond_63

    if-eqz p1, :cond_63

    .line 1501
    const/16 v4, 0x97

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1504
    :cond_63
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1505
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int v6, v0, v1

    sub-int/2addr v4, v6

    .line 1506
    .end local v2    # "lastLen":I
    .restart local v4    # "lastLen":I
    move v2, v4

    goto/16 :goto_121

    .line 1396
    .end local v3    # "name":[B
    .end local v4    # "lastLen":I
    .restart local v2    # "lastLen":I
    :sswitch_71
    invoke-virtual {p0, v7}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1397
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v3

    .line 1398
    .local v3, "first":I
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1399
    const/16 v4, 0x83

    if-le v3, v6, :cond_98

    .line 1401
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v6

    .line 1403
    .local v6, "index":I
    sget-object v7, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    array-length v7, v7

    if-ge v6, v7, :cond_97

    .line 1404
    sget-object v7, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v7, v7, v6

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    .line 1405
    .local v7, "type":[B
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1409
    .end local v6    # "index":I
    .end local v7    # "type":[B
    :cond_97
    goto :goto_a7

    .line 1411
    :cond_98
    invoke-static {p0, v8}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v6

    .line 1412
    .local v6, "type":[B
    if-eqz v6, :cond_a7

    if-eqz p1, :cond_a7

    .line 1413
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1417
    .end local v6    # "type":[B
    :cond_a7
    :goto_a7
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1418
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int v6, v0, v1

    sub-int/2addr v4, v6

    .line 1419
    .end local v2    # "lastLen":I
    .restart local v4    # "lastLen":I
    move v2, v4

    goto :goto_121

    .line 1460
    .end local v3    # "first":I
    .end local v4    # "lastLen":I
    .restart local v2    # "lastLen":I
    :sswitch_b4
    invoke-virtual {p0, v7}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1461
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v3

    .line 1462
    .local v3, "firstValue":I
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1464
    const/16 v7, 0x20

    const/16 v9, 0x81

    if-le v3, v7, :cond_c6

    if-lt v3, v6, :cond_c8

    :cond_c6
    if-nez v3, :cond_f6

    .line 1467
    :cond_c8
    invoke-static {p0, v8}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v6

    .line 1469
    .local v6, "charsetStr":[B
    :try_start_cc
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v6}, Ljava/lang/String;-><init>([B)V

    invoke-static {v7}, Lcom/google/android/mms/pdu/CharacterSets;->getMibEnumValue(Ljava/lang/String;)I

    move-result v7

    .line 1471
    .local v7, "charsetInt":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {p1, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_cc .. :try_end_e0} :catch_e2

    .line 1476
    nop

    .end local v7    # "charsetInt":I
    goto :goto_f5

    .line 1472
    :catch_e2
    move-exception v7

    .line 1474
    .local v7, "e":Ljava/io/UnsupportedEncodingException;
    invoke-static {v6}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1475
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p1, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1477
    .end local v6    # "charsetStr":[B
    .end local v7    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_f5
    goto :goto_108

    .line 1479
    :cond_f6
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseIntegerValue(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v6

    long-to-int v4, v6

    .line 1480
    .local v4, "charset":I
    if-eqz p1, :cond_108

    .line 1481
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1485
    .end local v4    # "charset":I
    :cond_108
    :goto_108
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1486
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int v6, v0, v1

    sub-int/2addr v4, v6

    .line 1487
    .end local v2    # "lastLen":I
    .local v4, "lastLen":I
    move v2, v4

    goto :goto_121

    .line 1518
    .end local v3    # "firstValue":I
    .end local v4    # "lastLen":I
    .restart local v2    # "lastLen":I
    :cond_115
    invoke-static {p0, v2}, Lcom/google/android/mms/pdu/PduParser;->skipWapValue(Ljava/io/ByteArrayInputStream;I)I

    move-result v6

    const/4 v7, -0x1

    if-ne v7, v6, :cond_120

    .line 1519
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_121

    .line 1521
    :cond_120
    const/4 v2, 0x0

    .line 1526
    .end local v5    # "param":I
    :goto_121
    goto/16 :goto_b

    .line 1528
    :cond_123
    if-eqz v2, :cond_128

    .line 1529
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    :cond_128
    return-void

    nop

    :sswitch_data_12a
    .sparse-switch
        0x81 -> :sswitch_b4
        0x83 -> :sswitch_71
        0x85 -> :sswitch_52
        0x89 -> :sswitch_71
        0x8a -> :sswitch_33
        0x97 -> :sswitch_52
        0x99 -> :sswitch_33
    .end sparse-switch
.end method

.method protected static blacklist parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;
    .registers 8
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1036
    nop

    .line 1037
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1038
    const/4 v0, 0x0

    .line 1039
    .local v0, "returnValue":Lcom/google/android/mms/pdu/EncodedStringValue;
    const/4 v1, 0x0

    .line 1040
    .local v1, "charset":I
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v2

    .line 1041
    .local v2, "temp":I
    nop

    .line 1042
    and-int/lit16 v3, v2, 0xff

    .line 1043
    .local v3, "first":I
    if-nez v3, :cond_18

    .line 1044
    new-instance v4, Lcom/google/android/mms/pdu/EncodedStringValue;

    const-string v5, ""

    invoke-direct {v4, v5}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>(Ljava/lang/String;)V

    return-object v4

    .line 1047
    :cond_18
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1048
    const/16 v4, 0x20

    if-ge v3, v4, :cond_26

    .line 1049
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 1051
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v1

    .line 1054
    :cond_26
    const/4 v4, 0x0

    invoke-static {p0, v4}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v4

    .line 1057
    .local v4, "textString":[B
    if-eqz v1, :cond_34

    .line 1058
    :try_start_2d
    new-instance v5, Lcom/google/android/mms/pdu/EncodedStringValue;

    invoke-direct {v5, v1, v4}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>(I[B)V

    move-object v0, v5

    goto :goto_3a

    .line 1060
    :cond_34
    new-instance v5, Lcom/google/android/mms/pdu/EncodedStringValue;

    invoke-direct {v5, v4}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>([B)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_39} :catch_3c

    move-object v0, v5

    .line 1064
    :goto_3a
    nop

    .line 1066
    return-object v0

    .line 1062
    :catch_3c
    move-exception v5

    .line 1063
    .local v5, "e":Ljava/lang/Exception;
    const/4 v6, 0x0

    return-object v6
.end method

.method protected static blacklist parseExtContentTypeParams(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;Ljava/lang/Integer;II)Z
    .registers 6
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

    .line 2072
    .local p1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/4 v0, 0x0

    return v0
.end method

.method protected static blacklist parseIntegerValue(Ljava/io/ByteArrayInputStream;)J
    .registers 4
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1311
    nop

    .line 1312
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1313
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1314
    .local v0, "temp":I
    nop

    .line 1315
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1316
    const/16 v1, 0x7f

    if-le v0, v1, :cond_17

    .line 1317
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v1

    int-to-long v1, v1

    return-wide v1

    .line 1319
    :cond_17
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseLongInteger(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v1

    return-wide v1
.end method

.method protected static blacklist parseLongInteger(Ljava/io/ByteArrayInputStream;)J
    .registers 9
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1279
    nop

    .line 1280
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1281
    .local v0, "temp":I
    nop

    .line 1282
    and-int/lit16 v1, v0, 0xff

    .line 1284
    .local v1, "count":I
    const/16 v2, 0x8

    if-gt v1, v2, :cond_1f

    .line 1288
    const-wide/16 v3, 0x0

    .line 1290
    .local v3, "result":J
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_f
    if-ge v5, v1, :cond_1e

    .line 1291
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1292
    nop

    .line 1293
    shl-long/2addr v3, v2

    .line 1294
    and-int/lit16 v6, v0, 0xff

    int-to-long v6, v6

    add-long/2addr v3, v6

    .line 1290
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 1297
    .end local v5    # "i":I
    :cond_1e
    return-wide v3

    .line 1285
    .end local v3    # "result":J
    :cond_1f
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Octet count greater than 8 and I can\'t represent that!"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected static greylist parseShortInteger(Ljava/io/ByteArrayInputStream;)I
    .registers 3
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1256
    nop

    .line 1257
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1258
    .local v0, "temp":I
    nop

    .line 1259
    and-int/lit8 v1, v0, 0x7f

    return v1
.end method

.method protected static greylist parseUnsignedInt(Ljava/io/ByteArrayInputStream;)I
    .registers 5
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 973
    nop

    .line 974
    const/4 v0, 0x0

    .line 975
    .local v0, "result":I
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v1

    .line 976
    .local v1, "temp":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_a

    .line 977
    return v1

    .line 980
    :cond_a
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_1a

    .line 981
    shl-int/lit8 v0, v0, 0x7

    .line 982
    and-int/lit8 v3, v1, 0x7f

    or-int/2addr v0, v3

    .line 983
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v1

    .line 984
    if-ne v1, v2, :cond_a

    .line 985
    return v1

    .line 989
    :cond_1a
    shl-int/lit8 v0, v0, 0x7

    .line 990
    and-int/lit8 v2, v1, 0x7f

    or-int/2addr v0, v2

    .line 992
    return v0
.end method

.method protected static greylist parseValueLength(Ljava/io/ByteArrayInputStream;)I
    .registers 5
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 1011
    nop

    .line 1012
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v0

    .line 1013
    .local v0, "temp":I
    nop

    .line 1014
    and-int/lit16 v1, v0, 0xff

    .line 1016
    .local v1, "first":I
    const/16 v2, 0x1e

    if-gt v1, v2, :cond_d

    .line 1017
    return v1

    .line 1018
    :cond_d
    const/16 v2, 0x1f

    if-ne v1, v2, :cond_16

    .line 1019
    invoke-static {p0}, Lcom/google/android/mms/pdu/PduParser;->parseUnsignedInt(Ljava/io/ByteArrayInputStream;)I

    move-result v2

    return v2

    .line 1022
    :cond_16
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Value length > LENGTH_QUOTE!"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected static greylist parseWapString(Ljava/io/ByteArrayInputStream;I)[B
    .registers 5
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p1, "stringType"    # I

    .line 1079
    nop

    .line 1097
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1100
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v1

    .line 1101
    .local v1, "temp":I
    nop

    .line 1102
    if-ne v0, p1, :cond_14

    const/16 v2, 0x22

    if-ne v2, v1, :cond_14

    .line 1105
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    goto :goto_21

    .line 1106
    :cond_14
    if-nez p1, :cond_1e

    const/16 v2, 0x7f

    if-ne v2, v1, :cond_1e

    .line 1109
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    goto :goto_21

    .line 1112
    :cond_1e
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1120
    :goto_21
    invoke-static {p0, p1}, Lcom/google/android/mms/pdu/PduParser;->getWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    return-object v0
.end method

.method protected static blacklist skipWapValue(Ljava/io/ByteArrayInputStream;I)I
    .registers 5
    .param p0, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p1, "length"    # I

    .line 1331
    nop

    .line 1332
    new-array v0, p1, [B

    .line 1333
    .local v0, "area":[B
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Ljava/io/ByteArrayInputStream;->read([BII)I

    move-result v1

    .line 1334
    .local v1, "readLen":I
    if-ge v1, p1, :cond_c

    .line 1335
    const/4 v2, -0x1

    return v2

    .line 1337
    :cond_c
    return v1
.end method


# virtual methods
.method public greylist parse()Lcom/google/android/mms/pdu/GenericPdu;
    .registers 8

    .line 115
    iget-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mPduDataStream:Ljava/io/ByteArrayInputStream;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 116
    return-object v1

    .line 120
    :cond_6
    iget-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mPduDataStream:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0, v0}, Lcom/google/android/mms/pdu/PduParser;->parseHeaders(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/PduHeaders;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    .line 121
    iget-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    if-nez v0, :cond_13

    .line 123
    return-object v1

    .line 127
    :cond_13
    iget-object v0, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    const/16 v2, 0x8c

    invoke-virtual {v0, v2}, Lcom/google/android/mms/pdu/PduHeaders;->getOctet(I)I

    move-result v0

    .line 130
    .local v0, "messageType":I
    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-static {v2}, Lcom/google/android/mms/pdu/PduParser;->checkMandatoryHeader(Lcom/google/android/mms/pdu/PduHeaders;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 131
    const-string v2, "check mandatory headers failed!"

    invoke-static {v2}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 132
    return-object v1

    .line 135
    :cond_29
    const/16 v2, 0x80

    if-eq v2, v0, :cond_31

    const/16 v2, 0x84

    if-ne v2, v0, :cond_3e

    .line 138
    :cond_31
    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mPduDataStream:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0, v2}, Lcom/google/android/mms/pdu/PduParser;->parseParts(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/PduBody;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    .line 139
    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    if-nez v2, :cond_3e

    .line 141
    return-object v1

    .line 145
    :cond_3e
    packed-switch v0, :pswitch_data_d2

    .line 229
    const-string v2, "Parser doesn\'t support this message type in this version!"

    invoke-static {v2}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 230
    return-object v1

    .line 218
    :pswitch_47
    new-instance v1, Lcom/google/android/mms/pdu/ReadOrigInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/ReadOrigInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 220
    .local v1, "readOrigInd":Lcom/google/android/mms/pdu/ReadOrigInd;
    return-object v1

    .line 225
    .end local v1    # "readOrigInd":Lcom/google/android/mms/pdu/ReadOrigInd;
    :pswitch_4f
    new-instance v1, Lcom/google/android/mms/pdu/ReadRecInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/ReadRecInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 227
    .local v1, "readRecInd":Lcom/google/android/mms/pdu/ReadRecInd;
    return-object v1

    .line 204
    .end local v1    # "readRecInd":Lcom/google/android/mms/pdu/ReadRecInd;
    :pswitch_57
    new-instance v1, Lcom/google/android/mms/pdu/DeliveryInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/DeliveryInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 206
    .local v1, "deliveryInd":Lcom/google/android/mms/pdu/DeliveryInd;
    return-object v1

    .line 211
    .end local v1    # "deliveryInd":Lcom/google/android/mms/pdu/DeliveryInd;
    :pswitch_5f
    new-instance v1, Lcom/google/android/mms/pdu/AcknowledgeInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/AcknowledgeInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 213
    .local v1, "acknowledgeInd":Lcom/google/android/mms/pdu/AcknowledgeInd;
    return-object v1

    .line 176
    .end local v1    # "acknowledgeInd":Lcom/google/android/mms/pdu/AcknowledgeInd;
    :pswitch_67
    new-instance v2, Lcom/google/android/mms/pdu/RetrieveConf;

    iget-object v3, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    iget-object v4, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    invoke-direct {v2, v3, v4}, Lcom/google/android/mms/pdu/RetrieveConf;-><init>(Lcom/google/android/mms/pdu/PduHeaders;Lcom/google/android/mms/pdu/PduBody;)V

    .line 179
    .local v2, "retrieveConf":Lcom/google/android/mms/pdu/RetrieveConf;
    invoke-virtual {v2}, Lcom/google/android/mms/pdu/RetrieveConf;->getContentType()[B

    move-result-object v3

    .line 180
    .local v3, "contentType":[B
    if-nez v3, :cond_77

    .line 181
    return-object v1

    .line 183
    :cond_77
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    .line 184
    .local v4, "ctTypeStr":Ljava/lang/String;
    const-string v5, "application/vnd.wap.multipart.mixed"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    .line 185
    const-string v5, "application/vnd.wap.multipart.related"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    .line 186
    const-string v5, "application/vnd.wap.multipart.alternative"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_95

    goto :goto_ae

    .line 191
    :cond_95
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ad

    .line 194
    iget-object v1, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v1

    .line 195
    .local v1, "firstPart":Lcom/google/android/mms/pdu/PduPart;
    iget-object v6, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    invoke-virtual {v6}, Lcom/google/android/mms/pdu/PduBody;->removeAll()V

    .line 196
    iget-object v6, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    invoke-virtual {v6, v5, v1}, Lcom/google/android/mms/pdu/PduBody;->addPart(ILcom/google/android/mms/pdu/PduPart;)V

    .line 197
    return-object v2

    .line 199
    .end local v1    # "firstPart":Lcom/google/android/mms/pdu/PduPart;
    :cond_ad
    return-object v1

    .line 190
    :cond_ae
    :goto_ae
    return-object v2

    .line 169
    .end local v2    # "retrieveConf":Lcom/google/android/mms/pdu/RetrieveConf;
    .end local v3    # "contentType":[B
    .end local v4    # "ctTypeStr":Ljava/lang/String;
    :pswitch_af
    new-instance v1, Lcom/google/android/mms/pdu/NotifyRespInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/NotifyRespInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 171
    .local v1, "notifyRespInd":Lcom/google/android/mms/pdu/NotifyRespInd;
    return-object v1

    .line 162
    .end local v1    # "notifyRespInd":Lcom/google/android/mms/pdu/NotifyRespInd;
    :pswitch_b7
    new-instance v1, Lcom/google/android/mms/pdu/NotificationInd;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/NotificationInd;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 164
    .local v1, "notificationInd":Lcom/google/android/mms/pdu/NotificationInd;
    return-object v1

    .line 156
    .end local v1    # "notificationInd":Lcom/google/android/mms/pdu/NotificationInd;
    :pswitch_bf
    new-instance v1, Lcom/google/android/mms/pdu/SendConf;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v1, v2}, Lcom/google/android/mms/pdu/SendConf;-><init>(Lcom/google/android/mms/pdu/PduHeaders;)V

    .line 157
    .local v1, "sendConf":Lcom/google/android/mms/pdu/SendConf;
    return-object v1

    .line 150
    .end local v1    # "sendConf":Lcom/google/android/mms/pdu/SendConf;
    :pswitch_c7
    new-instance v1, Lcom/google/android/mms/pdu/SendReq;

    iget-object v2, p0, Lcom/google/android/mms/pdu/PduParser;->mHeaders:Lcom/google/android/mms/pdu/PduHeaders;

    iget-object v3, p0, Lcom/google/android/mms/pdu/PduParser;->mBody:Lcom/google/android/mms/pdu/PduBody;

    invoke-direct {v1, v2, v3}, Lcom/google/android/mms/pdu/SendReq;-><init>(Lcom/google/android/mms/pdu/PduHeaders;Lcom/google/android/mms/pdu/PduBody;)V

    .line 151
    .local v1, "sendReq":Lcom/google/android/mms/pdu/SendReq;
    return-object v1

    nop

    :pswitch_data_d2
    .packed-switch 0x80
        :pswitch_c7
        :pswitch_bf
        :pswitch_b7
        :pswitch_af
        :pswitch_67
        :pswitch_5f
        :pswitch_57
        :pswitch_4f
        :pswitch_47
    .end packed-switch
.end method

.method protected blacklist parseExtPartHeader(Ljava/io/ByteArrayInputStream;Lcom/google/android/mms/pdu/PduPart;III)Z
    .registers 7
    .param p1, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p2, "part"    # Lcom/google/android/mms/pdu/PduPart;
    .param p3, "header"    # I
    .param p4, "startPos"    # I
    .param p5, "length"    # I

    .line 2057
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist parseHeaders(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/PduHeaders;
    .registers 19
    .param p1, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 241
    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_6

    .line 242
    return-object v2

    .line 244
    :cond_6
    const/4 v0, 0x1

    .line 245
    .local v0, "keepParsing":Z
    new-instance v3, Lcom/google/android/mms/pdu/PduHeaders;

    invoke-direct {v3}, Lcom/google/android/mms/pdu/PduHeaders;-><init>()V

    move v4, v0

    .line 247
    .end local v0    # "keepParsing":Z
    .local v3, "headers":Lcom/google/android/mms/pdu/PduHeaders;
    .local v4, "keepParsing":Z
    :goto_d
    if-eqz v4, :cond_467

    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v0

    if-lez v0, :cond_467

    .line 248
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 249
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v5

    .line 251
    .local v5, "headerField":I
    const/16 v6, 0x20

    const/4 v7, 0x0

    if-lt v5, v6, :cond_2e

    const/16 v6, 0x7f

    if-gt v5, v6, :cond_2e

    .line 252
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 253
    invoke-static {v1, v7}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 258
    .local v0, "bVal":[B
    goto :goto_d

    .line 260
    .end local v0    # "bVal":[B
    :cond_2e
    const/16 v6, 0x81

    const-string v8, "/"

    const-string v10, " is not Integer-Value"

    const-string v11, "is not Octet header field!"

    const-string v12, " into the header filed: "

    const-string v13, "Set invalid Octet value: "

    const/16 v14, 0x80

    const-string v15, "is not Text-String header field!"

    const-string v7, "is not Encoded-String-Value header field!"

    const-string v9, "is not Long-Integer header field!"

    const-string v16, "null pointer error!"

    packed-switch v5, :pswitch_data_468

    .line 825
    :pswitch_47
    const-string v0, "Unknown header"

    invoke-static {v0}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    goto/16 :goto_465

    .line 780
    :pswitch_4e
    invoke-static {v1, v2}, Lcom/google/android/mms/pdu/PduParser;->parseContentType(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;)[B

    .line 784
    goto/16 :goto_465

    .line 371
    :pswitch_53
    :try_start_53
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseIntegerValue(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v6

    .line 376
    .local v6, "value":J
    invoke-virtual {v3, v6, v7, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setLongInteger(JI)V
    :try_end_5a
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_5a} :catch_5c

    .line 380
    .end local v6    # "value":J
    goto/16 :goto_465

    .line 377
    :catch_5c
    move-exception v0

    .line 378
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 379
    return-object v2

    .line 758
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :pswitch_72
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 761
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    .line 765
    :try_start_78
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseIntegerValue(Ljava/io/ByteArrayInputStream;)J
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7b} :catch_7d

    .line 769
    goto/16 :goto_465

    .line 766
    :catch_7d
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 767
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 768
    return-object v2

    .line 736
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :pswitch_95
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 739
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    .line 742
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;

    .line 746
    goto/16 :goto_465

    .line 698
    :pswitch_a0
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 702
    :try_start_a3
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseIntegerValue(Ljava/io/ByteArrayInputStream;)J
    :try_end_a6
    .catch Ljava/lang/RuntimeException; {:try_start_a3 .. :try_end_a6} :catch_c8

    .line 706
    nop

    .line 710
    :try_start_a7
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseLongInteger(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v6

    .line 715
    .local v6, "perviouslySentDate":J
    const/16 v0, 0xa1

    invoke-virtual {v3, v6, v7, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setLongInteger(JI)V
    :try_end_b0
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_b0} :catch_b2

    .line 720
    .end local v6    # "perviouslySentDate":J
    goto/16 :goto_465

    .line 717
    :catch_b2
    move-exception v0

    .line 718
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 719
    return-object v2

    .line 703
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_c8
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 704
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 705
    return-object v2

    .line 663
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :pswitch_e0
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 667
    :try_start_e3
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseIntegerValue(Ljava/io/ByteArrayInputStream;)J
    :try_end_e6
    .catch Ljava/lang/RuntimeException; {:try_start_e3 .. :try_end_e6} :catch_114

    .line 671
    nop

    .line 674
    nop

    .line 675
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 676
    .local v6, "previouslySentBy":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-eqz v6, :cond_465

    .line 682
    const/16 v0, 0xa0

    :try_start_f0
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setEncodedStringValue(Lcom/google/android/mms/pdu/EncodedStringValue;I)V
    :try_end_f3
    .catch Ljava/lang/NullPointerException; {:try_start_f0 .. :try_end_f3} :catch_10d
    .catch Ljava/lang/RuntimeException; {:try_start_f0 .. :try_end_f3} :catch_f5

    .line 689
    :goto_f3
    goto/16 :goto_465

    .line 686
    :catch_f5
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 687
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 688
    return-object v2

    .line 684
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_10d
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 685
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_f3

    .line 668
    .end local v6    # "previouslySentBy":Lcom/google/android/mms/pdu/EncodedStringValue;
    :catch_114
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 669
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 670
    return-object v2

    .line 433
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :pswitch_12c
    nop

    .line 434
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 435
    .local v6, "value":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-eqz v6, :cond_465

    .line 441
    :try_start_133
    invoke-virtual {v3, v6, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setEncodedStringValue(Lcom/google/android/mms/pdu/EncodedStringValue;I)V
    :try_end_136
    .catch Ljava/lang/NullPointerException; {:try_start_133 .. :try_end_136} :catch_150
    .catch Ljava/lang/RuntimeException; {:try_start_133 .. :try_end_136} :catch_138

    .line 447
    :goto_136
    goto/16 :goto_465

    .line 444
    :catch_138
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 445
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 446
    return-object v2

    .line 442
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_150
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 443
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_136

    .line 640
    .end local v6    # "value":Lcom/google/android/mms/pdu/EncodedStringValue;
    :pswitch_157
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseShortInteger(Ljava/io/ByteArrayInputStream;)I

    move-result v6

    .line 647
    .local v6, "version":I
    const/16 v0, 0x8d

    :try_start_15d
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setOctet(II)V
    :try_end_160
    .catch Lcom/google/android/mms/InvalidHeaderValueException; {:try_start_15d .. :try_end_160} :catch_17a
    .catch Ljava/lang/RuntimeException; {:try_start_15d .. :try_end_160} :catch_162

    .line 655
    goto/16 :goto_465

    .line 652
    :catch_162
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 653
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 654
    return-object v2

    .line 648
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_17a
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 649
    .local v0, "e":Lcom/google/android/mms/InvalidHeaderValueException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 651
    return-object v2

    .line 263
    .end local v0    # "e":Lcom/google/android/mms/InvalidHeaderValueException;
    .end local v6    # "version":I
    :pswitch_19a
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v6

    .line 267
    .local v6, "messageType":I
    packed-switch v6, :pswitch_data_4ea

    .line 287
    :try_start_1a1
    invoke-virtual {v3, v6, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setOctet(II)V
    :try_end_1a4
    .catch Lcom/google/android/mms/InvalidHeaderValueException; {:try_start_1a1 .. :try_end_1a4} :catch_1c0
    .catch Ljava/lang/RuntimeException; {:try_start_1a1 .. :try_end_1a4} :catch_1a8

    goto :goto_1a6

    .line 284
    :pswitch_1a5
    return-object v2

    .line 295
    :goto_1a6
    goto/16 :goto_465

    .line 292
    :catch_1a8
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 293
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 294
    return-object v2

    .line 288
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_1c0
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 289
    .local v0, "e":Lcom/google/android/mms/InvalidHeaderValueException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 291
    return-object v2

    .line 588
    .end local v0    # "e":Lcom/google/android/mms/InvalidHeaderValueException;
    .end local v6    # "messageType":I
    :pswitch_1e0
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 589
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v7

    .line 595
    .local v7, "messageClass":I
    const/16 v0, 0x8a

    if-lt v7, v14, :cond_23d

    .line 598
    if-ne v14, v7, :cond_1fb

    .line 599
    :try_start_1ed
    const-string v6, "personal"

    .line 600
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 599
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V

    goto :goto_23b

    .line 617
    :catch_1f7
    move-exception v0

    goto :goto_223

    .line 615
    :catch_1f9
    move-exception v0

    goto :goto_238

    .line 602
    :cond_1fb
    if-ne v6, v7, :cond_207

    .line 603
    const-string v6, "advertisement"

    .line 604
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 603
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V

    goto :goto_23b

    .line 606
    :cond_207
    const/16 v6, 0x82

    if-ne v6, v7, :cond_215

    .line 607
    const-string v6, "informational"

    .line 608
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 607
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V

    goto :goto_23b

    .line 610
    :cond_215
    const/16 v6, 0x83

    if-ne v6, v7, :cond_23b

    .line 611
    const-string v6, "auto"

    .line 612
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    .line 611
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V
    :try_end_222
    .catch Ljava/lang/NullPointerException; {:try_start_1ed .. :try_end_222} :catch_1f9
    .catch Ljava/lang/RuntimeException; {:try_start_1ed .. :try_end_222} :catch_1f7

    goto :goto_23b

    .line 618
    .local v0, "e":Ljava/lang/RuntimeException;
    :goto_223
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 619
    return-object v2

    .line 616
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_238
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 620
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :cond_23b
    :goto_23b
    goto/16 :goto_465

    .line 623
    :cond_23d
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 624
    const/4 v6, 0x0

    invoke-static {v1, v6}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v6

    .line 625
    .local v6, "messageClassString":[B
    if-eqz v6, :cond_26a

    .line 627
    :try_start_247
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V
    :try_end_24a
    .catch Ljava/lang/NullPointerException; {:try_start_247 .. :try_end_24a} :catch_263
    .catch Ljava/lang/RuntimeException; {:try_start_247 .. :try_end_24a} :catch_24b

    .line 633
    :goto_24a
    goto :goto_26a

    .line 630
    :catch_24b
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 631
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 632
    return-object v2

    .line 628
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_263
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 629
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_24a

    .line 636
    .end local v6    # "messageClassString":[B
    :cond_26a
    :goto_26a
    goto/16 :goto_465

    .line 535
    .end local v7    # "messageClass":I
    :pswitch_26c
    const/4 v6, 0x0

    .line 536
    .local v6, "from":Lcom/google/android/mms/pdu/EncodedStringValue;
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 539
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v9

    .line 542
    .local v9, "fromToken":I
    if-ne v14, v9, :cond_2a3

    .line 544
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 545
    if-eqz v6, :cond_2b0

    .line 546
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/EncodedStringValue;->getTextString()[B

    move-result-object v10

    .line 547
    .local v10, "address":[B
    if-eqz v10, :cond_2a2

    .line 548
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v10}, Ljava/lang/String;-><init>([B)V

    .line 549
    .local v0, "str":Ljava/lang/String;
    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 550
    .local v8, "endIndex":I
    if-lez v8, :cond_294

    .line 551
    const/4 v11, 0x0

    invoke-virtual {v0, v11, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_295

    .line 550
    :cond_294
    move-object v11, v0

    .line 554
    .end local v0    # "str":Ljava/lang/String;
    .local v11, "str":Ljava/lang/String;
    :goto_295
    :try_start_295
    invoke-virtual {v11}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/EncodedStringValue;->setTextString([B)V
    :try_end_29c
    .catch Ljava/lang/NullPointerException; {:try_start_295 .. :try_end_29c} :catch_29d

    .line 558
    goto :goto_2a2

    .line 555
    :catch_29d
    move-exception v0

    .line 556
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 557
    return-object v2

    .line 560
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v8    # "endIndex":I
    .end local v10    # "address":[B
    .end local v11    # "str":Ljava/lang/String;
    :cond_2a2
    :goto_2a2
    goto :goto_2b0

    .line 563
    :cond_2a3
    :try_start_2a3
    new-instance v0, Lcom/google/android/mms/pdu/EncodedStringValue;

    const-string v8, "insert-address-token"

    .line 564
    invoke-virtual {v8}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>([B)V
    :try_end_2ae
    .catch Ljava/lang/NullPointerException; {:try_start_2a3 .. :try_end_2ae} :catch_2d6

    move-object v6, v0

    .line 568
    nop

    .line 576
    :cond_2b0
    :goto_2b0
    const/16 v0, 0x89

    :try_start_2b2
    invoke-virtual {v3, v6, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setEncodedStringValue(Lcom/google/android/mms/pdu/EncodedStringValue;I)V
    :try_end_2b5
    .catch Ljava/lang/NullPointerException; {:try_start_2b2 .. :try_end_2b5} :catch_2cf
    .catch Ljava/lang/RuntimeException; {:try_start_2b2 .. :try_end_2b5} :catch_2b7

    .line 582
    :goto_2b5
    goto/16 :goto_465

    .line 579
    :catch_2b7
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 580
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 581
    return-object v2

    .line 577
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_2cf
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 578
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_2b5

    .line 565
    :catch_2d6
    move-exception v0

    .line 566
    .restart local v0    # "e":Ljava/lang/NullPointerException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 567
    return-object v2

    .line 498
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v6    # "from":Lcom/google/android/mms/pdu/EncodedStringValue;
    .end local v9    # "fromToken":I
    :pswitch_2ec
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    .line 501
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v7

    .line 506
    .local v7, "token":I
    :try_start_2f3
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseLongInteger(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v10
    :try_end_2f7
    .catch Ljava/lang/RuntimeException; {:try_start_2f3 .. :try_end_2f7} :catch_31f

    .line 510
    .local v10, "timeValue":J
    nop

    .line 511
    if-ne v6, v7, :cond_302

    .line 514
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    const-wide/16 v14, 0x3e8

    div-long/2addr v12, v14

    add-long/2addr v10, v12

    .line 522
    :cond_302
    :try_start_302
    invoke-virtual {v3, v10, v11, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setLongInteger(JI)V
    :try_end_305
    .catch Ljava/lang/RuntimeException; {:try_start_302 .. :try_end_305} :catch_307

    .line 526
    goto/16 :goto_465

    .line 523
    :catch_307
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 524
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 525
    return-object v2

    .line 507
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v10    # "timeValue":J
    :catch_31f
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 508
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 509
    return-object v2

    .line 327
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v7    # "token":I
    :pswitch_337
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->extractByteValue(Ljava/io/ByteArrayInputStream;)I

    move-result v6

    .line 334
    .local v6, "value":I
    :try_start_33b
    invoke-virtual {v3, v6, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setOctet(II)V
    :try_end_33e
    .catch Lcom/google/android/mms/InvalidHeaderValueException; {:try_start_33b .. :try_end_33e} :catch_358
    .catch Ljava/lang/RuntimeException; {:try_start_33b .. :try_end_33e} :catch_340

    .line 342
    goto/16 :goto_465

    .line 339
    :catch_340
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 340
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 341
    return-object v2

    .line 335
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_358
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 336
    .local v0, "e":Lcom/google/android/mms/InvalidHeaderValueException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 338
    return-object v2

    .line 352
    .end local v0    # "e":Lcom/google/android/mms/InvalidHeaderValueException;
    .end local v6    # "value":I
    :pswitch_378
    :try_start_378
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseLongInteger(Ljava/io/ByteArrayInputStream;)J

    move-result-wide v6

    .line 357
    .local v6, "value":J
    invoke-virtual {v3, v6, v7, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setLongInteger(JI)V
    :try_end_37f
    .catch Ljava/lang/RuntimeException; {:try_start_378 .. :try_end_37f} :catch_381

    .line 361
    .end local v6    # "value":J
    goto/16 :goto_465

    .line 358
    :catch_381
    move-exception v0

    .line 359
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 360
    return-object v2

    .line 788
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :pswitch_397
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v6, v0

    .line 790
    .local v6, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    nop

    .line 791
    invoke-static {v1, v6}, Lcom/google/android/mms/pdu/PduParser;->parseContentType(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;)[B

    move-result-object v7

    .line 793
    .local v7, "contentType":[B
    if-eqz v7, :cond_3c9

    .line 799
    const/16 v0, 0x84

    :try_start_3a6
    invoke-virtual {v3, v7, v0}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V
    :try_end_3a9
    .catch Ljava/lang/NullPointerException; {:try_start_3a6 .. :try_end_3a9} :catch_3c2
    .catch Ljava/lang/RuntimeException; {:try_start_3a6 .. :try_end_3a9} :catch_3aa

    .line 805
    :goto_3a9
    goto :goto_3c9

    .line 802
    :catch_3aa
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 803
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 804
    return-object v2

    .line 800
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_3c2
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 801
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_3a9

    .line 809
    :cond_3c9
    :goto_3c9
    const/16 v0, 0x99

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    sput-object v0, Lcom/google/android/mms/pdu/PduParser;->mStartParam:[B

    .line 812
    const/16 v8, 0x83

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    sput-object v0, Lcom/google/android/mms/pdu/PduParser;->mTypeParam:[B

    .line 814
    const/4 v0, 0x0

    .line 815
    .end local v4    # "keepParsing":Z
    .local v0, "keepParsing":Z
    move v4, v0

    goto/16 :goto_465

    .line 405
    .end local v0    # "keepParsing":Z
    .end local v6    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    .end local v7    # "contentType":[B
    .restart local v4    # "keepParsing":Z
    :pswitch_3e9
    const/4 v0, 0x0

    invoke-static {v1, v0}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v6

    .line 406
    .local v6, "value":[B
    if-eqz v6, :cond_465

    .line 412
    :try_start_3f0
    invoke-virtual {v3, v6, v5}, Lcom/google/android/mms/pdu/PduHeaders;->setTextString([BI)V
    :try_end_3f3
    .catch Ljava/lang/NullPointerException; {:try_start_3f0 .. :try_end_3f3} :catch_40d
    .catch Ljava/lang/RuntimeException; {:try_start_3f0 .. :try_end_3f3} :catch_3f5

    .line 418
    :goto_3f3
    goto/16 :goto_465

    .line 415
    :catch_3f5
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 416
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 417
    return-object v2

    .line 413
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_40d
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 414
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_3f3

    .line 457
    .end local v6    # "value":[B
    :pswitch_414
    nop

    .line 458
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseEncodedStringValue(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v6

    .line 459
    .local v6, "value":Lcom/google/android/mms/pdu/EncodedStringValue;
    if-eqz v6, :cond_465

    .line 460
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/EncodedStringValue;->getTextString()[B

    move-result-object v9

    .line 461
    .local v9, "address":[B
    if-eqz v9, :cond_441

    .line 462
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v9}, Ljava/lang/String;-><init>([B)V

    .line 467
    .local v0, "str":Ljava/lang/String;
    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 468
    .restart local v8    # "endIndex":I
    if-lez v8, :cond_433

    .line 469
    const/4 v10, 0x0

    invoke-virtual {v0, v10, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_434

    .line 468
    :cond_433
    move-object v10, v0

    .line 472
    .end local v0    # "str":Ljava/lang/String;
    .local v10, "str":Ljava/lang/String;
    :goto_434
    :try_start_434
    invoke-virtual {v10}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/EncodedStringValue;->setTextString([B)V
    :try_end_43b
    .catch Ljava/lang/NullPointerException; {:try_start_434 .. :try_end_43b} :catch_43c

    .line 476
    goto :goto_441

    .line 473
    :catch_43c
    move-exception v0

    .line 474
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 475
    return-object v2

    .line 480
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v8    # "endIndex":I
    .end local v10    # "str":Ljava/lang/String;
    :cond_441
    :goto_441
    :try_start_441
    invoke-virtual {v3, v6, v5}, Lcom/google/android/mms/pdu/PduHeaders;->appendEncodedStringValue(Lcom/google/android/mms/pdu/EncodedStringValue;I)V
    :try_end_444
    .catch Ljava/lang/NullPointerException; {:try_start_441 .. :try_end_444} :catch_45d
    .catch Ljava/lang/RuntimeException; {:try_start_441 .. :try_end_444} :catch_445

    .line 486
    :goto_444
    goto :goto_464

    .line 483
    :catch_445
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 484
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 485
    return-object v2

    .line 481
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_45d
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 482
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static/range {v16 .. v16}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/NullPointerException;
    goto :goto_444

    .line 487
    .end local v9    # "address":[B
    :goto_464
    nop

    .line 828
    .end local v5    # "headerField":I
    .end local v6    # "value":Lcom/google/android/mms/pdu/EncodedStringValue;
    :cond_465
    :goto_465
    goto/16 :goto_d

    .line 830
    :cond_467
    return-object v3

    :pswitch_data_468
    .packed-switch 0x81
        :pswitch_414
        :pswitch_414
        :pswitch_3e9
        :pswitch_397
        :pswitch_378
        :pswitch_337
        :pswitch_2ec
        :pswitch_2ec
        :pswitch_26c
        :pswitch_1e0
        :pswitch_3e9
        :pswitch_19a
        :pswitch_157
        :pswitch_378
        :pswitch_337
        :pswitch_337
        :pswitch_337
        :pswitch_337
        :pswitch_12c
        :pswitch_337
        :pswitch_337
        :pswitch_12c
        :pswitch_414
        :pswitch_3e9
        :pswitch_337
        :pswitch_12c
        :pswitch_337
        :pswitch_337
        :pswitch_2ec
        :pswitch_3e9
        :pswitch_378
        :pswitch_e0
        :pswitch_a0
        :pswitch_337
        :pswitch_337
        :pswitch_95
        :pswitch_337
        :pswitch_12c
        :pswitch_337
        :pswitch_47
        :pswitch_337
        :pswitch_72
        :pswitch_337
        :pswitch_72
        :pswitch_53
        :pswitch_47
        :pswitch_53
        :pswitch_47
        :pswitch_337
        :pswitch_4e
        :pswitch_53
        :pswitch_337
        :pswitch_12c
        :pswitch_12c
        :pswitch_3e9
        :pswitch_3e9
        :pswitch_3e9
        :pswitch_337
        :pswitch_337
        :pswitch_337
        :pswitch_3e9
        :pswitch_3e9
        :pswitch_337
    .end packed-switch

    :pswitch_data_4ea
    .packed-switch 0x89
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
        :pswitch_1a5
    .end packed-switch
.end method

.method protected greylist parsePartHeaders(Ljava/io/ByteArrayInputStream;Lcom/google/android/mms/pdu/PduPart;I)Z
    .registers 20
    .param p1, "pduDataStream"    # Ljava/io/ByteArrayInputStream;
    .param p2, "part"    # Lcom/google/android/mms/pdu/PduPart;
    .param p3, "length"    # I

    .line 1620
    move-object/from16 v6, p1

    move-object/from16 v7, p2

    .line 1621
    nop

    .line 1622
    nop

    .line 1640
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v8

    .line 1641
    .local v8, "startPos":I
    const/4 v0, 0x0

    .line 1642
    .local v0, "tempPos":I
    move/from16 v1, p3

    move v9, v0

    .line 1643
    .end local v0    # "tempPos":I
    .local v1, "lastLen":I
    .local v9, "tempPos":I
    :goto_e
    const-string v10, "Corrupt Part headers"

    const-string v11, "PduParser"

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-lez v1, :cond_12a

    .line 1644
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v14

    .line 1645
    .local v14, "header":I
    nop

    .line 1646
    add-int/lit8 v15, v1, -0x1

    .line 1648
    .end local v1    # "lastLen":I
    .local v15, "lastLen":I
    const/16 v0, 0x7f

    const/4 v5, -0x1

    if-le v14, v0, :cond_f0

    .line 1650
    sparse-switch v14, :sswitch_data_132

    .line 1737
    move-object/from16 v4, p0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v3, v14

    move v4, v8

    move v13, v5

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/mms/pdu/PduParser;->parseExtPartHeader(Ljava/io/ByteArrayInputStream;Lcom/google/android/mms/pdu/PduPart;III)Z

    move-result v0

    if-ne v0, v12, :cond_e2

    .line 1738
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v0

    .line 1739
    .end local v9    # "tempPos":I
    .restart local v0    # "tempPos":I
    sub-int v1, v8, v0

    sub-int v1, p3, v1

    move v9, v0

    .end local v15    # "lastLen":I
    .restart local v1    # "lastLen":I
    goto/16 :goto_128

    .line 1669
    .end local v0    # "tempPos":I
    .end local v1    # "lastLen":I
    .restart local v9    # "tempPos":I
    .restart local v15    # "lastLen":I
    :sswitch_43
    invoke-static {v6, v12}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 1670
    .local v0, "contentId":[B
    if-eqz v0, :cond_4c

    .line 1671
    invoke-virtual {v7, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentId([B)V

    .line 1674
    :cond_4c
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1675
    .end local v9    # "tempPos":I
    .local v1, "tempPos":I
    sub-int v2, v8, v1

    sub-int v2, p3, v2

    .line 1676
    .end local v15    # "lastLen":I
    .local v2, "lastLen":I
    move v9, v1

    move v1, v2

    goto/16 :goto_128

    .line 1692
    .end local v0    # "contentId":[B
    .end local v1    # "tempPos":I
    .end local v2    # "lastLen":I
    .restart local v9    # "tempPos":I
    .restart local v15    # "lastLen":I
    :sswitch_58
    move-object/from16 v4, p0

    iget-boolean v0, v4, Lcom/google/android/mms/pdu/PduParser;->mParseContentDisposition:Z

    if-eqz v0, :cond_ca

    .line 1693
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseValueLength(Ljava/io/ByteArrayInputStream;)I

    move-result v0

    .line 1694
    .local v0, "len":I
    invoke-virtual {v6, v12}, Ljava/io/ByteArrayInputStream;->mark(I)V

    .line 1695
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1696
    .local v1, "thisStartPos":I
    const/4 v2, 0x0

    .line 1697
    .local v2, "thisEndPos":I
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v3

    .line 1699
    .local v3, "value":I
    const/16 v5, 0x80

    if-ne v3, v5, :cond_78

    .line 1700
    sget-object v5, Lcom/google/android/mms/pdu/PduPart;->DISPOSITION_FROM_DATA:[B

    invoke-virtual {v7, v5}, Lcom/google/android/mms/pdu/PduPart;->setContentDisposition([B)V

    goto :goto_96

    .line 1701
    :cond_78
    const/16 v5, 0x81

    if-ne v3, v5, :cond_82

    .line 1702
    sget-object v5, Lcom/google/android/mms/pdu/PduPart;->DISPOSITION_ATTACHMENT:[B

    invoke-virtual {v7, v5}, Lcom/google/android/mms/pdu/PduPart;->setContentDisposition([B)V

    goto :goto_96

    .line 1703
    :cond_82
    const/16 v5, 0x82

    if-ne v3, v5, :cond_8c

    .line 1704
    sget-object v5, Lcom/google/android/mms/pdu/PduPart;->DISPOSITION_INLINE:[B

    invoke-virtual {v7, v5}, Lcom/google/android/mms/pdu/PduPart;->setContentDisposition([B)V

    goto :goto_96

    .line 1706
    :cond_8c
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->reset()V

    .line 1708
    invoke-static {v6, v13}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/google/android/mms/pdu/PduPart;->setContentDisposition([B)V

    .line 1713
    :goto_96
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v2

    .line 1714
    sub-int v5, v1, v2

    if-ge v5, v0, :cond_be

    .line 1715
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v3

    .line 1716
    const/16 v5, 0x98

    if-ne v3, v5, :cond_ad

    .line 1717
    invoke-static {v6, v13}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/google/android/mms/pdu/PduPart;->setFilename([B)V

    .line 1722
    :cond_ad
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v2

    .line 1723
    sub-int v5, v1, v2

    if-ge v5, v0, :cond_be

    .line 1724
    sub-int v5, v1, v2

    sub-int v5, v0, v5

    .line 1725
    .local v5, "last":I
    new-array v10, v5, [B

    .line 1726
    .local v10, "temp":[B
    invoke-virtual {v6, v10, v13, v5}, Ljava/io/ByteArrayInputStream;->read([BII)I

    .line 1730
    .end local v5    # "last":I
    .end local v10    # "temp":[B
    :cond_be
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v5

    .line 1731
    .end local v9    # "tempPos":I
    .local v5, "tempPos":I
    sub-int v9, v8, v5

    sub-int v0, p3, v9

    .line 1732
    .end local v1    # "thisStartPos":I
    .end local v2    # "thisEndPos":I
    .end local v3    # "value":I
    .end local v15    # "lastLen":I
    .local v0, "lastLen":I
    move v1, v0

    move v9, v5

    goto/16 :goto_128

    .line 1692
    .end local v0    # "lastLen":I
    .end local v5    # "tempPos":I
    .restart local v9    # "tempPos":I
    .restart local v15    # "lastLen":I
    :cond_ca
    move v1, v15

    goto :goto_128

    .line 1656
    :sswitch_cc
    move-object/from16 v4, p0

    invoke-static {v6, v13}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 1657
    .local v0, "contentLocation":[B
    if-eqz v0, :cond_d7

    .line 1658
    invoke-virtual {v7, v0}, Lcom/google/android/mms/pdu/PduPart;->setContentLocation([B)V

    .line 1661
    :cond_d7
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v1

    .line 1662
    .end local v9    # "tempPos":I
    .local v1, "tempPos":I
    sub-int v2, v8, v1

    sub-int v2, p3, v2

    .line 1663
    .end local v15    # "lastLen":I
    .local v2, "lastLen":I
    move v9, v1

    move v1, v2

    goto :goto_128

    .line 1745
    .end local v0    # "contentLocation":[B
    .end local v1    # "tempPos":I
    .end local v2    # "lastLen":I
    .restart local v9    # "tempPos":I
    .restart local v15    # "lastLen":I
    :cond_e2
    invoke-static {v6, v15}, Lcom/google/android/mms/pdu/PduParser;->skipWapValue(Ljava/io/ByteArrayInputStream;I)I

    move-result v0

    if-ne v13, v0, :cond_ed

    .line 1746
    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1747
    const/4 v1, 0x0

    return v1

    .line 1749
    :cond_ed
    const/4 v0, 0x0

    .line 1751
    .end local v15    # "lastLen":I
    .local v0, "lastLen":I
    move v1, v0

    goto :goto_128

    .line 1753
    .end local v0    # "lastLen":I
    .restart local v15    # "lastLen":I
    :cond_f0
    move v1, v13

    move v13, v5

    const/16 v2, 0x20

    if-lt v14, v2, :cond_11b

    if-gt v14, v0, :cond_11b

    .line 1755
    invoke-static {v6, v1}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v0

    .line 1756
    .local v0, "tempHeader":[B
    invoke-static {v6, v1}, Lcom/google/android/mms/pdu/PduParser;->parseWapString(Ljava/io/ByteArrayInputStream;I)[B

    move-result-object v1

    .line 1759
    .local v1, "tempValue":[B
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    .line 1760
    const-string v3, "Content-Transfer-Encoding"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-ne v12, v2, :cond_110

    .line 1761
    invoke-virtual {v7, v1}, Lcom/google/android/mms/pdu/PduPart;->setContentTransferEncoding([B)V

    .line 1764
    :cond_110
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v2

    .line 1765
    .end local v9    # "tempPos":I
    .local v2, "tempPos":I
    sub-int v3, v8, v2

    sub-int v0, p3, v3

    .line 1766
    .end local v1    # "tempValue":[B
    .end local v15    # "lastLen":I
    .local v0, "lastLen":I
    move v1, v0

    move v9, v2

    goto :goto_128

    .line 1771
    .end local v0    # "lastLen":I
    .end local v2    # "tempPos":I
    .restart local v9    # "tempPos":I
    .restart local v15    # "lastLen":I
    :cond_11b
    invoke-static {v6, v15}, Lcom/google/android/mms/pdu/PduParser;->skipWapValue(Ljava/io/ByteArrayInputStream;I)I

    move-result v0

    if-ne v13, v0, :cond_126

    .line 1772
    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1773
    const/4 v0, 0x0

    return v0

    .line 1775
    :cond_126
    const/4 v0, 0x0

    move v1, v0

    .line 1777
    .end local v14    # "header":I
    .end local v15    # "lastLen":I
    .local v1, "lastLen":I
    :goto_128
    goto/16 :goto_e

    .line 1779
    :cond_12a
    move v0, v13

    if-eqz v1, :cond_131

    .line 1780
    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1781
    return v0

    .line 1784
    :cond_131
    return v12

    :sswitch_data_132
    .sparse-switch
        0x8e -> :sswitch_cc
        0xae -> :sswitch_58
        0xc0 -> :sswitch_43
        0xc5 -> :sswitch_58
    .end sparse-switch
.end method

.method protected blacklist parseParts(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/PduBody;
    .registers 22
    .param p1, "pduDataStream"    # Ljava/io/ByteArrayInputStream;

    .line 840
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_8

    .line 841
    return-object v2

    .line 844
    :cond_8
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseUnsignedInt(Ljava/io/ByteArrayInputStream;)I

    move-result v3

    .line 845
    .local v3, "count":I
    new-instance v4, Lcom/google/android/mms/pdu/PduBody;

    invoke-direct {v4}, Lcom/google/android/mms/pdu/PduBody;-><init>()V

    .line 847
    .local v4, "body":Lcom/google/android/mms/pdu/PduBody;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_12
    if-ge v5, v3, :cond_125

    .line 848
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseUnsignedInt(Ljava/io/ByteArrayInputStream;)I

    move-result v6

    .line 849
    .local v6, "headerLength":I
    invoke-static/range {p1 .. p1}, Lcom/google/android/mms/pdu/PduParser;->parseUnsignedInt(Ljava/io/ByteArrayInputStream;)I

    move-result v7

    .line 850
    .local v7, "dataLength":I
    new-instance v8, Lcom/google/android/mms/pdu/PduPart;

    invoke-direct {v8}, Lcom/google/android/mms/pdu/PduPart;-><init>()V

    .line 851
    .local v8, "part":Lcom/google/android/mms/pdu/PduPart;
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v9

    .line 852
    .local v9, "startPos":I
    if-gtz v9, :cond_28

    .line 854
    return-object v2

    .line 858
    :cond_28
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 859
    .local v10, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    invoke-static {v1, v10}, Lcom/google/android/mms/pdu/PduParser;->parseContentType(Ljava/io/ByteArrayInputStream;Ljava/util/HashMap;)[B

    move-result-object v11

    .line 860
    .local v11, "contentType":[B
    const/4 v12, 0x0

    if-eqz v11, :cond_38

    .line 861
    invoke-virtual {v8, v11}, Lcom/google/android/mms/pdu/PduPart;->setContentType([B)V

    goto :goto_43

    .line 863
    :cond_38
    sget-object v13, Lcom/google/android/mms/pdu/PduContentTypes;->contentTypes:[Ljava/lang/String;

    aget-object v13, v13, v12

    invoke-virtual {v13}, Ljava/lang/String;->getBytes()[B

    move-result-object v13

    invoke-virtual {v8, v13}, Lcom/google/android/mms/pdu/PduPart;->setContentType([B)V

    .line 867
    :goto_43
    const/16 v13, 0x97

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    .line 868
    .local v13, "name":[B
    if-eqz v13, :cond_54

    .line 869
    invoke-virtual {v8, v13}, Lcom/google/android/mms/pdu/PduPart;->setName([B)V

    .line 873
    :cond_54
    const/16 v14, 0x81

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    .line 874
    .local v14, "charset":Ljava/lang/Integer;
    if-eqz v14, :cond_69

    .line 875
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-virtual {v8, v15}, Lcom/google/android/mms/pdu/PduPart;->setCharset(I)V

    .line 879
    :cond_69
    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v15

    .line 880
    .local v15, "endPos":I
    sub-int v16, v9, v15

    sub-int v12, v6, v16

    .line 881
    .local v12, "partHeaderLen":I
    if-lez v12, :cond_7a

    .line 882
    invoke-virtual {v0, v1, v8, v12}, Lcom/google/android/mms/pdu/PduParser;->parsePartHeaders(Ljava/io/ByteArrayInputStream;Lcom/google/android/mms/pdu/PduPart;I)Z

    move-result v16

    if-nez v16, :cond_7d

    .line 884
    return-object v2

    .line 886
    :cond_7a
    if-gez v12, :cond_7d

    .line 888
    return-object v2

    .line 894
    :cond_7d
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getContentLocation()[B

    move-result-object v16

    if-nez v16, :cond_a5

    .line 895
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getName()[B

    move-result-object v16

    if-nez v16, :cond_a5

    .line 896
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getFilename()[B

    move-result-object v16

    if-nez v16, :cond_a5

    .line 897
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getContentId()[B

    move-result-object v16

    if-nez v16, :cond_a5

    .line 898
    nop

    .line 899
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    .line 898
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->toOctalString(J)Ljava/lang/String;

    move-result-object v16

    .line 899
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 898
    invoke-virtual {v8, v2}, Lcom/google/android/mms/pdu/PduPart;->setContentLocation([B)V

    .line 903
    :cond_a5
    if-lez v7, :cond_109

    .line 904
    new-array v2, v7, [B

    .line 905
    .local v2, "partData":[B
    move/from16 v16, v3

    .end local v3    # "count":I
    .local v16, "count":I
    new-instance v3, Ljava/lang/String;

    move/from16 v18, v6

    .end local v6    # "headerLength":I
    .local v18, "headerLength":I
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/lang/String;-><init>([B)V

    .line 906
    .local v3, "partContentType":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6, v7}, Ljava/io/ByteArrayInputStream;->read([BII)I

    .line 907
    const-string v6, "application/vnd.wap.multipart.alternative"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d2

    .line 909
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v6}, Lcom/google/android/mms/pdu/PduParser;->parseParts(Ljava/io/ByteArrayInputStream;)Lcom/google/android/mms/pdu/PduBody;

    move-result-object v6

    .line 911
    .local v6, "childBody":Lcom/google/android/mms/pdu/PduBody;
    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v8

    .line 912
    .end local v6    # "childBody":Lcom/google/android/mms/pdu/PduBody;
    const/4 v0, 0x0

    goto :goto_10e

    .line 914
    :cond_d2
    invoke-virtual {v8}, Lcom/google/android/mms/pdu/PduPart;->getContentTransferEncoding()[B

    move-result-object v0

    .line 915
    .local v0, "partDataEncoding":[B
    if-eqz v0, :cond_f9

    .line 916
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v0}, Ljava/lang/String;-><init>([B)V

    .line 917
    .local v6, "encoding":Ljava/lang/String;
    move-object/from16 v19, v0

    .end local v0    # "partDataEncoding":[B
    .local v19, "partDataEncoding":[B
    const-string v0, "base64"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 919
    invoke-static {v2}, Lcom/google/android/mms/pdu/Base64;->decodeBase64([B)[B

    move-result-object v2

    goto :goto_fb

    .line 920
    :cond_ec
    const-string v0, "quoted-printable"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 922
    invoke-static {v2}, Lcom/google/android/mms/pdu/QuotedPrintable;->decodeQuotedPrintable([B)[B

    move-result-object v2

    goto :goto_fb

    .line 915
    .end local v6    # "encoding":Ljava/lang/String;
    .end local v19    # "partDataEncoding":[B
    .restart local v0    # "partDataEncoding":[B
    :cond_f9
    move-object/from16 v19, v0

    .line 927
    .end local v0    # "partDataEncoding":[B
    .restart local v19    # "partDataEncoding":[B
    :cond_fb
    :goto_fb
    if-nez v2, :cond_104

    .line 928
    const-string v0, "Decode part data error!"

    invoke-static {v0}, Lcom/google/android/mms/pdu/PduParser;->log(Ljava/lang/String;)V

    .line 929
    const/4 v0, 0x0

    return-object v0

    .line 931
    :cond_104
    const/4 v0, 0x0

    invoke-virtual {v8, v2}, Lcom/google/android/mms/pdu/PduPart;->setData([B)V

    goto :goto_10e

    .line 903
    .end local v2    # "partData":[B
    .end local v16    # "count":I
    .end local v18    # "headerLength":I
    .end local v19    # "partDataEncoding":[B
    .local v3, "count":I
    .local v6, "headerLength":I
    :cond_109
    move/from16 v16, v3

    move/from16 v18, v6

    const/4 v0, 0x0

    .line 936
    .end local v3    # "count":I
    .end local v6    # "headerLength":I
    .restart local v16    # "count":I
    .restart local v18    # "headerLength":I
    :goto_10e
    invoke-static {v8}, Lcom/google/android/mms/pdu/PduParser;->checkPartPosition(Lcom/google/android/mms/pdu/PduPart;)I

    move-result v2

    if-nez v2, :cond_119

    .line 938
    const/4 v2, 0x0

    invoke-virtual {v4, v2, v8}, Lcom/google/android/mms/pdu/PduBody;->addPart(ILcom/google/android/mms/pdu/PduPart;)V

    goto :goto_11c

    .line 941
    :cond_119
    invoke-virtual {v4, v8}, Lcom/google/android/mms/pdu/PduBody;->addPart(Lcom/google/android/mms/pdu/PduPart;)Z

    .line 847
    .end local v7    # "dataLength":I
    .end local v8    # "part":Lcom/google/android/mms/pdu/PduPart;
    .end local v9    # "startPos":I
    .end local v10    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Object;>;"
    .end local v11    # "contentType":[B
    .end local v12    # "partHeaderLen":I
    .end local v13    # "name":[B
    .end local v14    # "charset":Ljava/lang/Integer;
    .end local v15    # "endPos":I
    .end local v18    # "headerLength":I
    :goto_11c
    add-int/lit8 v5, v5, 0x1

    move-object v2, v0

    move/from16 v3, v16

    move-object/from16 v0, p0

    goto/16 :goto_12

    .line 945
    .end local v5    # "i":I
    .end local v16    # "count":I
    .restart local v3    # "count":I
    :cond_125
    return-object v4
.end method
