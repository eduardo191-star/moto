.class public Lcom/android/server/wifi/util/CertificateSubjectInfo;
.super Ljava/lang/Object;
.source "CertificateSubjectInfo.java"


# instance fields
.field public commonName:Ljava/lang/String;

.field public country:Ljava/lang/String;

.field public email:Ljava/lang/String;

.field public location:Ljava/lang/String;

.field public organization:Ljava/lang/String;

.field public rawData:Ljava/lang/String;

.field public state:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->rawData:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->organization:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->location:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->state:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->country:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->email:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;
    .registers 11

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 56
    :cond_4
    new-instance v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;

    invoke-direct {v1}, Lcom/android/server/wifi/util/CertificateSubjectInfo;-><init>()V

    .line 57
    iput-object p0, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->rawData:Ljava/lang/String;

    .line 61
    const-string v2, "(?<!\\\\),"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 63
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    const-string v5, "CertificateSubjectInfo"

    if-ge v4, v2, :cond_e1

    aget-object v6, p0, v4

    .line 65
    invoke-static {v6}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->unescapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_21

    return-object v0

    .line 67
    :cond_21
    const-string v7, "CN="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x3

    if-eqz v7, :cond_3a

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3a

    .line 68
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    goto/16 :goto_dd

    .line 69
    :cond_3a
    const-string v7, "O="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v9, 0x2

    if-eqz v7, :cond_53

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->organization:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 70
    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->organization:Ljava/lang/String;

    goto/16 :goto_dd

    .line 71
    :cond_53
    const-string v7, "L="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6b

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->location:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6b

    .line 72
    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->location:Ljava/lang/String;

    goto/16 :goto_dd

    .line 73
    :cond_6b
    const-string v7, "ST="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_82

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->state:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_82

    .line 74
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->state:Ljava/lang/String;

    goto :goto_dd

    .line 75
    :cond_82
    const-string v7, "C="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_99

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->country:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_99

    .line 76
    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->country:Ljava/lang/String;

    goto :goto_dd

    .line 77
    :cond_99
    const-string v7, "1.2.840.113549.1.9.1=#1614"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d4

    iget-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->email:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_d4

    const/16 v7, 0x1a

    .line 78
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 80
    :try_start_af
    new-instance v7, Ljava/lang/String;

    .line 81
    invoke-virtual {v6}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    invoke-static {v6, v3}, Landroid/net/wifi/util/HexEncoding;->decode([CZ)[B

    move-result-object v6

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v7, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->email:Ljava/lang/String;
    :try_end_c0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_af .. :try_end_c0} :catch_c1

    goto :goto_dd

    :catch_c1
    move-exception v6

    .line 84
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Failed to decode email: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_dd

    .line 87
    :cond_d4
    const-string v7, "Ignore an unknown or duplicate subject RDN: "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_dd
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_14

    .line 90
    :cond_e1
    iget-object p0, v1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_ef

    .line 91
    const-string p0, "Parsed an invalid certificate without a common name"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_ef
    return-object v1
.end method

.method private static unescapeString(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 107
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_d
    const/4 v6, 0x0

    const-string v7, "Unable to unescape string: "

    const-string v8, "CertificateSubjectInfo"

    if-ge v4, v2, :cond_38

    aget-char v9, v1, v4

    const/16 v10, 0x5c

    if-ne v9, v10, :cond_1e

    if-nez v5, :cond_1e

    const/4 v5, 0x1

    goto :goto_35

    :cond_1e
    if-eqz v5, :cond_31

    .line 113
    const-string v5, ",=+<>#;\"\\"

    invoke-virtual {v5, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v10, -0x1

    if-ne v5, v10, :cond_31

    .line 114
    invoke-virtual {v7, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    .line 117
    :cond_31
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v5, v3

    :goto_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_38
    if-eqz v5, :cond_42

    .line 122
    invoke-virtual {v7, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    .line 125
    :cond_42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Raw="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->rawData:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Common Name="

    .line 132
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Organization="

    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->organization:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Location="

    .line 134
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->location:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", State="

    .line 135
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Country="

    .line 136
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->country:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Contact="

    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/util/CertificateSubjectInfo;->email:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
