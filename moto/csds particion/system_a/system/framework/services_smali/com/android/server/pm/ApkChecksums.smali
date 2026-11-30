.class public Lcom/android/server/pm/ApkChecksums;
.super Ljava/lang/Object;
.source "ApkChecksums.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/ApkChecksums$Injector;
    }
.end annotation


# static fields
.field static final ALGO_MD5:Ljava/lang/String; = "MD5"

.field static final ALGO_SHA1:Ljava/lang/String; = "SHA1"

.field static final ALGO_SHA256:Ljava/lang/String; = "SHA256"

.field static final ALGO_SHA512:Ljava/lang/String; = "SHA512"

.field private static final DIGESTS_FILE_EXTENSION:Ljava/lang/String; = ".digests"

.field private static final DIGESTS_SIGNATURE_FILE_EXTENSION:Ljava/lang/String; = ".signature"

.field private static final EMPTY_CERTIFICATE_ARRAY:[Ljava/security/cert/Certificate;

.field static final MAX_BUFFER_SIZE:I = 0x20000

.field private static final MAX_SIGNATURE_SIZE_BYTES:I = 0x8c00

.field static final MIN_BUFFER_SIZE:I = 0x1000

.field private static final PROCESS_REQUIRED_CHECKSUMS_DELAY_MILLIS:J = 0x3e8L

.field private static final PROCESS_REQUIRED_CHECKSUMS_TIMEOUT_MILLIS:J = 0x5265c00L

.field static final TAG:Ljava/lang/String; = "ApkChecksums"


# direct methods
.method public static synthetic $r8$lambda$F-X-x3Vm6znwrAJ3_YRu0cbqhZQ(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V
    .registers 7

    .line 0
    invoke-static/range {p0 .. p6}, Lcom/android/server/pm/ApkChecksums;->lambda$processRequiredChecksums$0(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 111
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/Certificate;

    sput-object v0, Lcom/android/server/pm/ApkChecksums;->EMPTY_CERTIFICATE_ARRAY:[Ljava/security/cert/Certificate;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildDigestsPathForApk(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "codePath"    # Ljava/lang/String;

    .line 180
    invoke-static {p0}, Landroid/content/pm/parsing/ApkLiteParseUtils;->isApkPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, ".apk"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".digests"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 181
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Code path is not an apk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static buildSignaturePathForDigests(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "digestsPath"    # Ljava/lang/String;

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".signature"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static calculateChecksumIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;II)V
    .registers 8
    .param p1, "split"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "required"    # I
    .param p4, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "II)V"
        }
    .end annotation

    .line 766
    .local p0, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    and-int v0, p3, p4

    if-eqz v0, :cond_20

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 767
    invoke-static {p2, p4}, Lcom/android/server/pm/ApkChecksums;->getApkChecksum(Ljava/io/File;I)[B

    move-result-object v0

    .line 768
    .local v0, "checksum":[B
    if-eqz v0, :cond_20

    .line 769
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/content/pm/ApkChecksum;

    invoke-direct {v2, p1, p4, v0}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 772
    .end local v0    # "checksum":[B
    :cond_20
    return-void
.end method

.method private static calculatePartialChecksumsIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;I)V
    .registers 20
    .param p1, "split"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "required"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "I)V"
        }
    .end annotation

    .line 825
    .local p0, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    move-object/from16 v1, p0

    const-string v2, "ApkChecksums"

    and-int/lit8 v0, p3, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x1

    nop

    if-eqz v0, :cond_19

    .line 827
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 826
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    move v0, v4

    goto :goto_1a

    :cond_19
    move v0, v3

    :goto_1a
    move v5, v0

    .line 828
    .local v5, "needSignatureSha256":Z
    and-int/lit8 v0, p3, 0x40

    nop

    if-eqz v0, :cond_2e

    .line 830
    const/16 v0, 0x40

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 829
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    move v3, v4

    goto :goto_2f

    :cond_2e
    nop

    :goto_2f
    nop

    .line 831
    .local v3, "needSignatureSha512":Z
    if-nez v5, :cond_35

    if-nez v3, :cond_35

    .line 832
    return-void

    .line 835
    :cond_35
    :try_start_35
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string/jumbo v4, "r"
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3a} :catch_bc
    .catch Ljava/security/DigestException; {:try_start_35 .. :try_end_3a} :catch_bc

    move-object/from16 v6, p2

    :try_start_3c
    invoke-direct {v0, v6, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3f} :catch_74
    .catch Ljava/security/DigestException; {:try_start_3c .. :try_end_3f} :catch_74

    move-object v4, v0

    .line 836
    .local v4, "raf":Ljava/io/RandomAccessFile;
    const/4 v7, 0x0

    .line 838
    .local v7, "signatureInfo":Landroid/util/apk/SignatureInfo;
    :try_start_41
    invoke-static {v4}, Landroid/util/apk/ApkSignatureSchemeV3Verifier;->findSignature(Ljava/io/RandomAccessFile;)Landroid/util/apk/SignatureInfo;

    move-result-object v0
    :try_end_45
    .catch Landroid/util/apk/SignatureNotFoundException; {:try_start_41 .. :try_end_45} :catch_4d
    .catchall {:try_start_41 .. :try_end_45} :catchall_47

    move-object v7, v0

    .line 844
    goto :goto_56

    .line 835
    .end local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    :catchall_47
    move-exception v0

    move-object/from16 v15, p1

    :goto_4a
    move-object v7, v0

    goto/16 :goto_b2

    .line 839
    .restart local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    :catch_4d
    move-exception v0

    move-object v8, v0

    .line 841
    .local v8, "e":Landroid/util/apk/SignatureNotFoundException;
    :try_start_4f
    invoke-static {v4}, Landroid/util/apk/ApkSignatureSchemeV2Verifier;->findSignature(Ljava/io/RandomAccessFile;)Landroid/util/apk/SignatureInfo;

    move-result-object v0
    :try_end_53
    .catch Landroid/util/apk/SignatureNotFoundException; {:try_start_4f .. :try_end_53} :catch_55
    .catchall {:try_start_4f .. :try_end_53} :catchall_47

    move-object v7, v0

    .line 843
    goto :goto_56

    .line 842
    :catch_55
    move-exception v0

    .line 845
    .end local v8    # "e":Landroid/util/apk/SignatureNotFoundException;
    :goto_56
    if-nez v7, :cond_78

    .line 846
    :try_start_58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "V2/V3 signatures not found in "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_70
    .catchall {:try_start_58 .. :try_end_70} :catchall_47

    .line 860
    :try_start_70
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_73} :catch_74
    .catch Ljava/security/DigestException; {:try_start_70 .. :try_end_73} :catch_74

    .line 847
    return-void

    .line 860
    .end local v4    # "raf":Ljava/io/RandomAccessFile;
    .end local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    :catch_74
    move-exception v0

    move-object/from16 v15, p1

    goto :goto_c1

    .line 850
    .restart local v4    # "raf":Ljava/io/RandomAccessFile;
    .restart local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    :cond_78
    :try_start_78
    invoke-static {v5, v3}, Lcom/android/server/pm/ApkChecksums;->getContentDigestAlgos(ZZ)[I

    move-result-object v0

    .line 852
    .local v0, "digestAlgos":[I
    nop

    .line 853
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v8

    .line 852
    invoke-static {v0, v8, v7}, Landroid/util/apk/ApkSigningBlockUtils;->computeContentDigestsPer1MbChunk([ILjava/io/FileDescriptor;Landroid/util/apk/SignatureInfo;)[[B

    move-result-object v8

    .line 854
    .local v8, "digests":[[B
    const/4 v9, 0x0

    .local v9, "i":I
    array-length v10, v0

    .local v10, "size":I
    :goto_87
    if-ge v9, v10, :cond_aa

    .line 855
    aget v11, v0, v9

    invoke-static {v11}, Lcom/android/server/pm/ApkChecksums;->getChecksumKindForContentDigestAlgo(I)I

    move-result v11

    .line 856
    .local v11, "checksumKind":I
    const/4 v12, -0x1

    if-eq v11, v12, :cond_a5

    .line 857
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v13, Landroid/content/pm/ApkChecksum;

    aget-object v14, v8, v9
    :try_end_9a
    .catchall {:try_start_78 .. :try_end_9a} :catchall_47

    move-object/from16 v15, p1

    :try_start_9c
    invoke-direct {v13, v15, v11, v14}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {v1, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a2
    .catchall {:try_start_9c .. :try_end_a2} :catchall_a3

    goto :goto_a7

    .line 835
    .end local v0    # "digestAlgos":[I
    .end local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    .end local v8    # "digests":[[B
    .end local v9    # "i":I
    .end local v10    # "size":I
    .end local v11    # "checksumKind":I
    :catchall_a3
    move-exception v0

    goto :goto_4a

    .line 856
    .restart local v0    # "digestAlgos":[I
    .restart local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    .restart local v8    # "digests":[[B
    .restart local v9    # "i":I
    .restart local v10    # "size":I
    .restart local v11    # "checksumKind":I
    :cond_a5
    move-object/from16 v15, p1

    .line 854
    .end local v11    # "checksumKind":I
    :goto_a7
    add-int/lit8 v9, v9, 0x1

    goto :goto_87

    :cond_aa
    move-object/from16 v15, p1

    .line 860
    .end local v0    # "digestAlgos":[I
    .end local v7    # "signatureInfo":Landroid/util/apk/SignatureInfo;
    .end local v8    # "digests":[[B
    .end local v9    # "i":I
    .end local v10    # "size":I
    :try_start_ac
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_af} :catch_b0
    .catch Ljava/security/DigestException; {:try_start_ac .. :try_end_af} :catch_b0

    .line 862
    .end local v4    # "raf":Ljava/io/RandomAccessFile;
    goto :goto_c7

    .line 860
    :catch_b0
    move-exception v0

    goto :goto_c1

    .line 835
    .restart local v4    # "raf":Ljava/io/RandomAccessFile;
    :goto_b2
    :try_start_b2
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_b6

    goto :goto_bb

    :catchall_b6
    move-exception v0

    move-object v8, v0

    :try_start_b8
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "needSignatureSha512":Z
    .end local v5    # "needSignatureSha256":Z
    .end local p0    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .end local p1    # "split":Ljava/lang/String;
    .end local p2    # "file":Ljava/io/File;
    .end local p3    # "required":I
    :goto_bb
    throw v7
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_b8 .. :try_end_bc} :catch_b0
    .catch Ljava/security/DigestException; {:try_start_b8 .. :try_end_bc} :catch_b0

    .line 860
    .end local v4    # "raf":Ljava/io/RandomAccessFile;
    .restart local v3    # "needSignatureSha512":Z
    .restart local v5    # "needSignatureSha256":Z
    .restart local p0    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .restart local p1    # "split":Ljava/lang/String;
    .restart local p2    # "file":Ljava/io/File;
    .restart local p3    # "required":I
    :catch_bc
    move-exception v0

    move-object/from16 v15, p1

    move-object/from16 v6, p2

    :goto_c1
    nop

    .line 861
    .local v0, "e":Ljava/lang/Exception;
    const-string v4, "Error computing hash."

    invoke-static {v2, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 863
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_c7
    return-void
.end method

.method private static convertToSet([Ljava/security/cert/Certificate;)Ljava/util/Set;
    .registers 7
    .param p0, "array"    # [Ljava/security/cert/Certificate;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/security/cert/Certificate;",
            ")",
            "Ljava/util/Set<",
            "Landroid/content/pm/Signature;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateEncodingException;
        }
    .end annotation

    .line 628
    if-nez p0, :cond_4

    .line 629
    const/4 v0, 0x0

    return-object v0

    .line 631
    :cond_4
    new-instance v0, Landroid/util/ArraySet;

    array-length v1, p0

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(I)V

    .line 632
    .local v0, "set":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    array-length v1, p0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_1f

    aget-object v3, p0, v2

    .line 633
    .local v3, "item":Ljava/security/cert/Certificate;
    new-instance v4, Landroid/content/pm/Signature;

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/content/pm/Signature;-><init>([B)V

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 632
    .end local v3    # "item":Ljava/security/cert/Certificate;
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 635
    :cond_1f
    return-object v0
.end method

.method private static extractHashFromFS(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ApkChecksum;
    .registers 8
    .param p0, "split"    # Ljava/lang/String;
    .param p1, "filePath"    # Ljava/lang/String;

    .line 652
    invoke-static {p1}, Lcom/android/internal/security/VerityUtils;->hasFsverity(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    .line 653
    invoke-static {p1}, Lcom/android/internal/security/VerityUtils;->getFsverityDigest(Ljava/lang/String;)[B

    move-result-object v0

    .line 654
    .local v0, "verityHash":[B
    if-eqz v0, :cond_13

    .line 655
    new-instance v2, Landroid/content/pm/ApkChecksum;

    invoke-direct {v2, p0, v1, v0}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    return-object v2

    .line 660
    .end local v0    # "verityHash":[B
    :cond_13
    nop

    .line 661
    const/4 v0, 0x0

    :try_start_15
    invoke-static {p1}, Landroid/util/apk/ApkSignatureSchemeV4Verifier;->extractCertificates(Ljava/lang/String;)Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;

    move-result-object v2

    .line 662
    .local v2, "signer":Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;
    iget-object v3, v2, Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;->contentDigests:Ljava/util/Map;

    .line 663
    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 662
    invoke-interface {v3, v4, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 664
    .local v3, "rootHash":[B
    if-eqz v3, :cond_3b

    .line 665
    new-instance v4, Landroid/content/pm/ApkChecksum;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 666
    invoke-static {v5, v3}, Lcom/android/server/pm/ApkChecksums;->verityHashForFile(Ljava/io/File;[B)[B

    move-result-object v5

    invoke-direct {v4, p0, v1, v5}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V
    :try_end_36
    .catch Landroid/util/apk/SignatureNotFoundException; {:try_start_15 .. :try_end_36} :catch_39
    .catch Ljava/security/SignatureException; {:try_start_15 .. :try_end_36} :catch_37
    .catch Ljava/lang/SecurityException; {:try_start_15 .. :try_end_36} :catch_37

    .line 665
    return-object v4

    .line 670
    .end local v2    # "signer":Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;
    .end local v3    # "rootHash":[B
    :catch_37
    move-exception v1

    goto :goto_3d

    .line 668
    :catch_39
    move-exception v1

    goto :goto_3c

    .line 664
    .restart local v2    # "signer":Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;
    .restart local v3    # "rootHash":[B
    :cond_3b
    nop

    .line 672
    .end local v2    # "signer":Landroid/util/apk/ApkSignatureSchemeV4Verifier$VerifiedSigner;
    .end local v3    # "rootHash":[B
    :goto_3c
    goto :goto_45

    .line 670
    :goto_3d
    nop

    .line 671
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "ApkChecksums"

    const-string v3, "V4 signature error"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 673
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_45
    return-object v0
.end method

.method private static extractHashFromV2V3Signature(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;
    .registers 13
    .param p0, "split"    # Ljava/lang/String;
    .param p1, "filePath"    # Ljava/lang/String;
    .param p2, "types"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;"
        }
    .end annotation

    .line 713
    const/4 v0, 0x0

    .line 714
    .local v0, "contentDigests":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;[B>;"
    invoke-static {}, Landroid/content/pm/parsing/result/ParseTypeImpl;->forDefaultParsing()Landroid/content/pm/parsing/result/ParseTypeImpl;

    move-result-object v1

    .line 715
    .local v1, "input":Landroid/content/pm/parsing/result/ParseTypeImpl;
    nop

    .line 716
    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v1, p1, v2, v3}, Landroid/util/apk/ApkSignatureVerifier;->verifySignaturesInternal(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;IZ)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .line 718
    .local v3, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Landroid/util/apk/ApkSignatureVerifier$SigningDetailsWithDigests;>;"
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_26

    .line 719
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getException()Ljava/lang/Exception;

    move-result-object v4

    instance-of v4, v4, Landroid/util/apk/SignatureNotFoundException;

    if-nez v4, :cond_2e

    .line 720
    const-string v4, "Signature verification error"

    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getException()Ljava/lang/Exception;

    move-result-object v5

    const-string v6, "ApkChecksums"

    invoke-static {v6, v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2e

    .line 723
    :cond_26
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/apk/ApkSignatureVerifier$SigningDetailsWithDigests;

    iget-object v0, v4, Landroid/util/apk/ApkSignatureVerifier$SigningDetailsWithDigests;->contentDigests:Ljava/util/Map;

    .line 726
    :cond_2e
    :goto_2e
    const/4 v4, 0x0

    if-nez v0, :cond_32

    .line 727
    return-object v4

    .line 730
    :cond_32
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 731
    .local v5, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    and-int/lit8 v6, p2, 0x20

    if-eqz v6, :cond_56

    .line 732
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 733
    .local v6, "hash":[B
    if-eqz v6, :cond_56

    .line 734
    const/16 v7, 0x20

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Landroid/content/pm/ApkChecksum;

    invoke-direct {v9, p0, v7, v6}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 738
    .end local v6    # "hash":[B
    :cond_56
    and-int/lit8 v6, p2, 0x40

    if-eqz v6, :cond_74

    .line 739
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 740
    .local v2, "hash":[B
    if-eqz v2, :cond_74

    .line 741
    const/16 v4, 0x40

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Landroid/content/pm/ApkChecksum;

    invoke-direct {v7, p0, v4, v2}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 745
    .end local v2    # "hash":[B
    :cond_74
    return-object v5
.end method

.method public static findDigestsForFile(Ljava/io/File;)Ljava/io/File;
    .registers 4
    .param p0, "targetFile"    # Ljava/io/File;

    .line 207
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/ApkChecksums;->buildDigestsPathForApk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 208
    .local v0, "digestsPath":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 209
    .local v1, "digestsFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_15

    move-object v2, v1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    return-object v2
.end method

.method public static findSignatureForDigests(Ljava/io/File;)Ljava/io/File;
    .registers 4
    .param p0, "digestsFile"    # Ljava/io/File;

    .line 217
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/pm/ApkChecksums;->buildSignaturePathForDigests(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 218
    .local v0, "signaturePath":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 219
    .local v1, "signatureFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_15

    move-object v2, v1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    return-object v2
.end method

.method private static getApkChecksum(Ljava/io/File;I)[B
    .registers 12
    .param p0, "file"    # Ljava/io/File;
    .param p1, "type"    # I

    .line 778
    const-string v0, "ApkChecksums"

    .line 779
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x20000

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    .line 778
    const-wide/16 v3, 0x1000

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 780
    .local v1, "bufferSize":I
    const/4 v2, 0x0

    :try_start_15
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1a} :catch_3e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_15 .. :try_end_1a} :catch_3c

    .line 781
    .local v3, "fis":Ljava/io/FileInputStream;
    :try_start_1a
    new-array v4, v1, [B

    .line 782
    .local v4, "buffer":[B
    const/4 v5, 0x0

    .line 784
    .local v5, "nread":I
    invoke-static {p1}, Lcom/android/server/pm/ApkChecksums;->getMessageDigestAlgoForChecksumKind(I)Ljava/lang/String;

    move-result-object v6

    .line 785
    .local v6, "algo":Ljava/lang/String;
    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v7

    .line 786
    .local v7, "md":Ljava/security/MessageDigest;
    :goto_25
    invoke-virtual {v3, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    move v5, v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_34

    .line 787
    const/4 v8, 0x0

    invoke-virtual {v7, v4, v8, v5}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_25

    .line 780
    .end local v4    # "buffer":[B
    .end local v5    # "nread":I
    .end local v6    # "algo":Ljava/lang/String;
    .end local v7    # "md":Ljava/security/MessageDigest;
    :catchall_32
    move-exception v4

    goto :goto_40

    .line 790
    .restart local v4    # "buffer":[B
    .restart local v5    # "nread":I
    .restart local v6    # "algo":Ljava/lang/String;
    .restart local v7    # "md":Ljava/security/MessageDigest;
    :cond_34
    invoke-virtual {v7}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v8
    :try_end_38
    .catchall {:try_start_1a .. :try_end_38} :catchall_32

    .line 791
    :try_start_38
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_3e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_38 .. :try_end_3b} :catch_3c

    .line 790
    return-object v8

    .line 794
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .end local v4    # "buffer":[B
    .end local v5    # "nread":I
    .end local v6    # "algo":Ljava/lang/String;
    .end local v7    # "md":Ljava/security/MessageDigest;
    :catch_3c
    move-exception v3

    goto :goto_49

    .line 791
    :catch_3e
    move-exception v3

    goto :goto_50

    .line 780
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    :goto_40
    :try_start_40
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v5

    :try_start_45
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "bufferSize":I
    .end local p0    # "file":Ljava/io/File;
    .end local p1    # "type":I
    :goto_48
    throw v4
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_49} :catch_3e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_45 .. :try_end_49} :catch_3c

    .line 794
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v1    # "bufferSize":I
    .restart local p0    # "file":Ljava/io/File;
    .restart local p1    # "type":I
    :goto_49
    nop

    .line 795
    .local v3, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v4, "Device does not support MessageDigest algorithm"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 796
    return-object v2

    .line 791
    .end local v3    # "e":Ljava/security/NoSuchAlgorithmException;
    :goto_50
    nop

    .line 792
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error reading "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " to compute hash."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 793
    return-object v2
.end method

.method private static getAvailableApkChecksums(Ljava/lang/String;Ljava/io/File;ILjava/lang/String;[Ljava/security/cert/Certificate;Ljava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)V
    .registers 10
    .param p0, "split"    # Ljava/lang/String;
    .param p1, "file"    # Ljava/io/File;
    .param p2, "types"    # I
    .param p3, "installerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "trustedInstallers"    # [Ljava/security/cert/Certificate;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "I",
            "Ljava/lang/String;",
            "[",
            "Ljava/security/cert/Certificate;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;",
            "Lcom/android/server/pm/ApkChecksums$Injector;",
            ")V"
        }
    .end annotation

    .line 400
    .local p5, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_7

    .line 401
    return-void

    .line 403
    :cond_7
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 406
    .local v0, "filePath":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-static {v1, p2, p5}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 408
    invoke-static {p0, v0}, Lcom/android/server/pm/ApkChecksums;->extractHashFromFS(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ApkChecksum;

    move-result-object v1

    .line 409
    .local v1, "checksum":Landroid/content/pm/ApkChecksum;
    if-eqz v1, :cond_23

    .line 410
    invoke-virtual {v1}, Landroid/content/pm/ApkChecksum;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    .end local v1    # "checksum":Landroid/content/pm/ApkChecksum;
    :cond_23
    const/16 v1, 0x20

    invoke-static {v1, p2, p5}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_33

    const/16 v1, 0x40

    invoke-static {v1, p2, p5}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 417
    :cond_33
    invoke-static {p0, v0, p2}, Lcom/android/server/pm/ApkChecksums;->extractHashFromV2V3Signature(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v1

    .line 419
    .local v1, "v2v3checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    if-eqz v1, :cond_3c

    .line 420
    invoke-interface {p5, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 426
    .end local v1    # "v2v3checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    :cond_3c
    invoke-static/range {p0 .. p6}, Lcom/android/server/pm/ApkChecksums;->getInstallerChecksums(Ljava/lang/String;Ljava/io/File;ILjava/lang/String;[Ljava/security/cert/Certificate;Ljava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)V

    .line 428
    return-void
.end method

.method private static getChecksumKindForContentDigestAlgo(I)I
    .registers 2
    .param p0, "contentDigestAlgo"    # I

    .line 813
    packed-switch p0, :pswitch_data_c

    .line 819
    const/4 v0, -0x1

    return v0

    .line 817
    :pswitch_5
    const/16 v0, 0x40

    return v0

    .line 815
    :pswitch_8
    const/16 v0, 0x20

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static getChecksums(Ljava/util/List;IILjava/lang/String;[Ljava/security/cert/Certificate;Landroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;)V
    .registers 24
    .param p1, "optional"    # I
    .param p2, "required"    # I
    .param p3, "installerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "trustedInstallers"    # [Ljava/security/cert/Certificate;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;>;II",
            "Ljava/lang/String;",
            "[",
            "Ljava/security/cert/Certificate;",
            "Landroid/content/pm/IOnChecksumsReadyListener;",
            "Lcom/android/server/pm/ApkChecksums$Injector;",
            ")V"
        }
    .end annotation

    .line 322
    .local p0, "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    move-object/from16 v8, p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    move-object v9, v0

    .line 323
    .local v9, "result":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v1

    move v2, v0

    .end local v0    # "i":I
    .local v1, "size":I
    .local v2, "i":I
    :goto_12
    if-ge v2, v1, :cond_4f

    .line 324
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 325
    .local v3, "split":Ljava/lang/String;
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/io/File;

    .line 326
    .local v4, "file":Ljava/io/File;
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v5, v0

    .line 327
    .local v5, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    or-int v12, p1, p2

    move-object v10, v3

    move-object v11, v4

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    move-object v15, v5

    move-object/from16 v16, p6

    :try_start_3e
    invoke-static/range {v10 .. v16}, Lcom/android/server/pm/ApkChecksums;->getAvailableApkChecksums(Ljava/lang/String;Ljava/io/File;ILjava/lang/String;[Ljava/security/cert/Certificate;Ljava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    .line 334
    goto :goto_4c

    .line 332
    :catchall_42
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 333
    .local v0, "e":Ljava/lang/Throwable;
    const-string v6, "ApkChecksums"

    const-string v7, "Preferred checksum calculation error"

    invoke-static {v6, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 323
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v3    # "split":Ljava/lang/String;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_4f
    nop

    .line 337
    .end local v1    # "size":I
    .end local v2    # "i":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 338
    .local v10, "startTime":J
    move-object/from16 v1, p0

    move-object v2, v9

    move/from16 v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-wide v6, v10

    invoke-static/range {v1 .. v7}, Lcom/android/server/pm/ApkChecksums;->processRequiredChecksums(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V

    .line 340
    return-void
.end method

.method private static getContentDigestAlgos(ZZ)[I
    .registers 4
    .param p0, "needSignatureSha256"    # Z
    .param p1, "needSignatureSha512"    # Z

    .line 802
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p0, :cond_b

    if-eqz p1, :cond_b

    .line 804
    filled-new-array {v1, v0}, [I

    move-result-object v0

    return-object v0

    .line 805
    :cond_b
    if-eqz p0, :cond_12

    .line 806
    filled-new-array {v1}, [I

    move-result-object v0

    return-object v0

    .line 808
    :cond_12
    filled-new-array {v0}, [I

    move-result-object v0

    return-object v0
.end method

.method private static getInstallerChecksums(Ljava/lang/String;Ljava/io/File;ILjava/lang/String;[Ljava/security/cert/Certificate;Ljava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)V
    .registers 24
    .param p0, "split"    # Ljava/lang/String;
    .param p1, "file"    # Ljava/io/File;
    .param p2, "types"    # I
    .param p3, "installerPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "trustedInstallers"    # [Ljava/security/cert/Certificate;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "I",
            "Ljava/lang/String;",
            "[",
            "Ljava/security/cert/Certificate;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;",
            "Lcom/android/server/pm/ApkChecksums$Injector;",
            ")V"
        }
    .end annotation

    .line 436
    .local p5, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const-string v4, "ApkChecksums"

    invoke-static/range {p3 .. p3}, Lcom/android/server/pm/PackageManagerServiceUtils;->isInstalledByAdb(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 437
    return-void

    .line 439
    :cond_f
    if-eqz v2, :cond_15

    array-length v0, v2

    if-nez v0, :cond_15

    .line 440
    return-void

    .line 443
    :cond_15
    invoke-static/range {p1 .. p1}, Lcom/android/server/pm/ApkChecksums;->findDigestsForFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 444
    .local v5, "digestsFile":Ljava/io/File;
    if-nez v5, :cond_1c

    .line 445
    return-void

    .line 447
    :cond_1c
    invoke-static {v5}, Lcom/android/server/pm/ApkChecksums;->findSignatureForDigests(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 450
    .local v6, "signatureFile":Ljava/io/File;
    :try_start_20
    invoke-static {v5}, Lcom/android/server/pm/ApkChecksums;->readChecksums(Ljava/io/File;)[Landroid/content/pm/Checksum;

    move-result-object v0

    .line 454
    .local v0, "digests":[Landroid/content/pm/Checksum;
    if-eqz v6, :cond_6e

    .line 455
    nop

    .line 456
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    invoke-static {v7}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v7

    .line 455
    invoke-static {v0, v7}, Lcom/android/server/pm/ApkChecksums;->verifySignature([Landroid/content/pm/Checksum;[B)[Ljava/security/cert/Certificate;

    move-result-object v7

    .line 457
    .local v7, "certificates":[Ljava/security/cert/Certificate;
    if-eqz v7, :cond_38

    array-length v8, v7

    if-nez v8, :cond_39

    :cond_38
    goto :goto_68

    .line 462
    :cond_39
    array-length v8, v7

    new-array v8, v8, [Landroid/content/pm/Signature;

    .line 463
    .local v8, "certs":[Landroid/content/pm/Signature;
    const/4 v9, 0x0

    .local v9, "i":I
    array-length v10, v7

    .local v10, "size":I
    :goto_3e
    if-ge v9, v10, :cond_65

    .line 464
    new-instance v11, Landroid/content/pm/Signature;

    aget-object v12, v7, v9

    invoke-virtual {v12}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/content/pm/Signature;-><init>([B)V

    aput-object v11, v8, v9

    .line 463
    add-int/lit8 v9, v9, 0x1

    goto :goto_3e

    .line 530
    .end local v0    # "digests":[Landroid/content/pm/Checksum;
    .end local v7    # "certificates":[Ljava/security/cert/Certificate;
    .end local v8    # "certs":[Landroid/content/pm/Signature;
    .end local v9    # "i":I
    .end local v10    # "size":I
    :catch_50
    move-exception v0

    move-object/from16 v2, p0

    move/from16 v14, p2

    goto/16 :goto_160

    .line 521
    :catch_57
    move-exception v0

    move-object/from16 v2, p0

    move/from16 v14, p2

    goto/16 :goto_167

    .line 519
    :catch_5e
    move-exception v0

    move-object/from16 v2, p0

    move/from16 v14, p2

    goto/16 :goto_181

    .line 463
    .restart local v0    # "digests":[Landroid/content/pm/Checksum;
    .restart local v7    # "certificates":[Ljava/security/cert/Certificate;
    .restart local v8    # "certs":[Landroid/content/pm/Signature;
    .restart local v9    # "i":I
    .restart local v10    # "size":I
    :cond_65
    nop

    .line 467
    .end local v9    # "i":I
    .end local v10    # "size":I
    const/4 v7, 0x0

    .line 468
    .local v7, "pastCerts":[Landroid/content/pm/Signature;
    goto :goto_8f

    .line 458
    .end local v8    # "certs":[Landroid/content/pm/Signature;
    .local v7, "certificates":[Ljava/security/cert/Certificate;
    :goto_68
    const-string v8, "Error validating signature"

    invoke-static {v4, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    return-void

    .line 469
    .end local v7    # "certificates":[Ljava/security/cert/Certificate;
    :cond_6e
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/ApkChecksums$Injector;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v7

    .line 471
    .local v7, "installer":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v7, :cond_7e

    .line 472
    const-string v8, "Installer package not found."

    invoke-static {v4, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    return-void

    .line 477
    :cond_7e
    invoke-interface {v7}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v8

    .line 478
    .restart local v8    # "certs":[Landroid/content/pm/Signature;
    invoke-interface {v7}, Lcom/android/server/pm/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/pm/SigningDetails;->getPastSigningCertificates()[Landroid/content/pm/Signature;

    move-result-object v9

    move-object v7, v9

    .line 480
    .local v7, "pastCerts":[Landroid/content/pm/Signature;
    :goto_8f
    if-eqz v8, :cond_156

    array-length v9, v8

    if-eqz v9, :cond_156

    const/4 v9, 0x0

    aget-object v10, v8, v9

    if-nez v10, :cond_9f

    move-object/from16 v2, p0

    move/from16 v14, p2

    goto/16 :goto_15a

    .line 487
    :cond_9f
    aget-object v10, v8, v9

    invoke-virtual {v10}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v10

    .line 489
    .local v10, "trustedCertBytes":[B
    invoke-static/range {p4 .. p4}, Lcom/android/server/pm/ApkChecksums;->convertToSet([Ljava/security/cert/Certificate;)Ljava/util/Set;

    move-result-object v11

    .line 491
    .local v11, "trusted":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    if-eqz v11, :cond_c4

    invoke-interface {v11}, Ljava/util/Set;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_c4

    .line 493
    invoke-static {v8, v11}, Lcom/android/server/pm/ApkChecksums;->isTrusted([Landroid/content/pm/Signature;Ljava/util/Set;)Landroid/content/pm/Signature;

    move-result-object v12

    .line 494
    .local v12, "trustedCert":Landroid/content/pm/Signature;
    if-nez v12, :cond_bc

    .line 495
    invoke-static {v7, v11}, Lcom/android/server/pm/ApkChecksums;->isTrusted([Landroid/content/pm/Signature;Ljava/util/Set;)Landroid/content/pm/Signature;

    move-result-object v13

    move-object v12, v13

    .line 497
    :cond_bc
    if-nez v12, :cond_bf

    .line 498
    return-void

    .line 500
    :cond_bf
    invoke-virtual {v12}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v13

    move-object v10, v13

    .line 504
    .end local v12    # "trustedCert":Landroid/content/pm/Signature;
    :cond_c4
    array-length v12, v0

    move v13, v9

    :goto_c6
    if-ge v13, v12, :cond_10f

    aget-object v14, v0, v13

    .line 505
    .local v14, "digest":Landroid/content/pm/Checksum;
    invoke-virtual {v14}, Landroid/content/pm/Checksum;->getType()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v3, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/pm/ApkChecksum;

    .line 506
    .local v15, "system":Landroid/content/pm/ApkChecksum;
    if-eqz v15, :cond_e8

    invoke-virtual {v15}, Landroid/content/pm/ApkChecksum;->getValue()[B

    move-result-object v9

    invoke-virtual {v14}, Landroid/content/pm/Checksum;->getValue()[B

    move-result-object v2

    invoke-static {v9, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_e9

    :cond_e8
    goto :goto_109

    .line 507
    :cond_e9
    new-instance v2, Ljava/security/InvalidParameterException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "System digest "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Landroid/content/pm/Checksum;->getType()I

    move-result v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " mismatch, can\'t bind installer-provided digests to the APK."

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v9}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    .end local v5    # "digestsFile":Ljava/io/File;
    .end local v6    # "signatureFile":Ljava/io/File;
    .end local p0    # "split":Ljava/lang/String;
    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "types":I
    .end local p3    # "installerPackageName":Ljava/lang/String;
    .end local p4    # "trustedInstallers":[Ljava/security/cert/Certificate;
    .end local p5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .end local p6    # "injector":Lcom/android/server/pm/ApkChecksums$Injector;
    throw v2

    .line 504
    .end local v14    # "digest":Landroid/content/pm/Checksum;
    .end local v15    # "system":Landroid/content/pm/ApkChecksum;
    .restart local v5    # "digestsFile":Ljava/io/File;
    .restart local v6    # "signatureFile":Ljava/io/File;
    .restart local p0    # "split":Ljava/lang/String;
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "types":I
    .restart local p3    # "installerPackageName":Ljava/lang/String;
    .restart local p4    # "trustedInstallers":[Ljava/security/cert/Certificate;
    .restart local p5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .restart local p6    # "injector":Lcom/android/server/pm/ApkChecksums$Injector;
    :goto_109
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p4

    const/4 v9, 0x0

    goto :goto_c6

    .line 513
    :cond_10f
    array-length v2, v0

    const/4 v9, 0x0

    :goto_111
    if-ge v9, v2, :cond_151

    aget-object v12, v0, v9

    .line 514
    .local v12, "digest":Landroid/content/pm/Checksum;
    invoke-virtual {v12}, Landroid/content/pm/Checksum;->getType()I

    move-result v13
    :try_end_119
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_119} :catch_5e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_20 .. :try_end_119} :catch_57
    .catch Ljava/security/SignatureException; {:try_start_20 .. :try_end_119} :catch_57
    .catch Ljava/security/InvalidParameterException; {:try_start_20 .. :try_end_119} :catch_57
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_20 .. :try_end_119} :catch_50

    move/from16 v14, p2

    :try_start_11b
    invoke-static {v13, v14, v3}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v13

    if-eqz v13, :cond_148

    .line 515
    invoke-virtual {v12}, Landroid/content/pm/Checksum;->getType()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v15, Landroid/content/pm/ApkChecksum;
    :try_end_12b
    .catch Ljava/io/IOException; {:try_start_11b .. :try_end_12b} :catch_144
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_11b .. :try_end_12b} :catch_140
    .catch Ljava/security/SignatureException; {:try_start_11b .. :try_end_12b} :catch_140
    .catch Ljava/security/InvalidParameterException; {:try_start_11b .. :try_end_12b} :catch_140
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_11b .. :try_end_12b} :catch_13c

    move/from16 v16, v2

    move-object/from16 v2, p0

    :try_start_12f
    invoke-direct {v15, v2, v12, v1, v10}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;Landroid/content/pm/Checksum;Ljava/lang/String;[B)V

    invoke-interface {v3, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14c

    .line 530
    .end local v0    # "digests":[Landroid/content/pm/Checksum;
    .end local v7    # "pastCerts":[Landroid/content/pm/Signature;
    .end local v8    # "certs":[Landroid/content/pm/Signature;
    .end local v10    # "trustedCertBytes":[B
    .end local v11    # "trusted":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    .end local v12    # "digest":Landroid/content/pm/Checksum;
    :catch_136
    move-exception v0

    goto :goto_160

    .line 521
    :catch_138
    move-exception v0

    goto :goto_167

    .line 519
    :catch_13a
    move-exception v0

    goto :goto_181

    .line 530
    :catch_13c
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_160

    .line 521
    :catch_140
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_167

    .line 519
    :catch_144
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_181

    .line 514
    .restart local v0    # "digests":[Landroid/content/pm/Checksum;
    .restart local v7    # "pastCerts":[Landroid/content/pm/Signature;
    .restart local v8    # "certs":[Landroid/content/pm/Signature;
    .restart local v10    # "trustedCertBytes":[B
    .restart local v11    # "trusted":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    .restart local v12    # "digest":Landroid/content/pm/Checksum;
    :cond_148
    move/from16 v16, v2

    move-object/from16 v2, p0

    .line 513
    .end local v12    # "digest":Landroid/content/pm/Checksum;
    :goto_14c
    add-int/lit8 v9, v9, 0x1

    move/from16 v2, v16

    goto :goto_111

    :cond_151
    move-object/from16 v2, p0

    move/from16 v14, p2

    .line 532
    .end local v0    # "digests":[Landroid/content/pm/Checksum;
    .end local v7    # "pastCerts":[Landroid/content/pm/Signature;
    .end local v8    # "certs":[Landroid/content/pm/Signature;
    .end local v10    # "trustedCertBytes":[B
    .end local v11    # "trusted":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    :goto_155
    goto :goto_188

    .line 480
    .restart local v0    # "digests":[Landroid/content/pm/Checksum;
    .restart local v7    # "pastCerts":[Landroid/content/pm/Signature;
    .restart local v8    # "certs":[Landroid/content/pm/Signature;
    :cond_156
    move-object/from16 v2, p0

    move/from16 v14, p2

    .line 481
    :goto_15a
    const-string v9, "Can\'t obtain certificates."

    invoke-static {v4, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15f
    .catch Ljava/io/IOException; {:try_start_12f .. :try_end_15f} :catch_13a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_12f .. :try_end_15f} :catch_138
    .catch Ljava/security/SignatureException; {:try_start_12f .. :try_end_15f} :catch_138
    .catch Ljava/security/InvalidParameterException; {:try_start_12f .. :try_end_15f} :catch_138
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_12f .. :try_end_15f} :catch_136

    .line 482
    return-void

    .line 530
    .end local v0    # "digests":[Landroid/content/pm/Checksum;
    .end local v7    # "pastCerts":[Landroid/content/pm/Signature;
    .end local v8    # "certs":[Landroid/content/pm/Signature;
    :goto_160
    nop

    .line 531
    .local v0, "e":Ljava/security/cert/CertificateEncodingException;
    const-string v7, "Error encoding trustedInstallers"

    invoke-static {v4, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_188

    .line 521
    .end local v0    # "e":Ljava/security/cert/CertificateEncodingException;
    :goto_167
    move-object v7, v0

    .line 522
    .local v7, "e":Ljava/lang/Exception;
    const-string v0, "Error validating digests. Invalid digests will be removed"

    invoke-static {v4, v0, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 524
    :try_start_16d
    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 525
    if-eqz v6, :cond_180

    .line 526
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_17d
    .catch Ljava/io/IOException; {:try_start_16d .. :try_end_17d} :catch_17e

    goto :goto_180

    .line 528
    :catch_17e
    move-exception v0

    goto :goto_155

    .line 529
    :cond_180
    :goto_180
    goto :goto_155

    .line 519
    .end local v7    # "e":Ljava/lang/Exception;
    :goto_181
    nop

    .line 520
    .local v0, "e":Ljava/io/IOException;
    const-string v7, "Error reading .digests or .signature"

    invoke-static {v4, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_155

    .line 533
    :goto_188
    return-void
.end method

.method private static getMessageDigestAlgoForChecksumKind(I)Ljava/lang/String;
    .registers 4
    .param p0, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 750
    sparse-switch p0, :sswitch_data_26

    .line 760
    new-instance v0, Ljava/security/NoSuchAlgorithmException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid checksum type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 758
    :sswitch_1a
    const-string v0, "SHA512"

    return-object v0

    .line 756
    :sswitch_1d
    const-string v0, "SHA256"

    return-object v0

    .line 754
    :sswitch_20
    const-string v0, "SHA1"

    return-object v0

    .line 752
    :sswitch_23
    const-string v0, "MD5"

    return-object v0

    :sswitch_data_26
    .sparse-switch
        0x2 -> :sswitch_23
        0x4 -> :sswitch_20
        0x8 -> :sswitch_1d
        0x10 -> :sswitch_1a
    .end sparse-switch
.end method

.method private static getRequiredApkChecksums(Ljava/lang/String;Ljava/io/File;ILjava/util/Map;)V
    .registers 10
    .param p0, "split"    # Ljava/lang/String;
    .param p1, "file"    # Ljava/io/File;
    .param p2, "types"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;)V"
        }
    .end annotation

    .line 582
    .local p3, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 585
    .local v0, "filePath":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-static {v1, p2, p3}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 587
    :try_start_b
    new-instance v2, Lcom/android/server/pm/ApkChecksums$1;

    invoke-direct {v2}, Lcom/android/server/pm/ApkChecksums$1;-><init>()V

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Landroid/util/apk/VerityBuilder;->generateFsVerityRootHash(Ljava/lang/String;[BLandroid/util/apk/ByteBufferFactory;)[B

    move-result-object v2

    .line 595
    .local v2, "generatedRootHash":[B
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/content/pm/ApkChecksum;

    .line 597
    invoke-static {p1, v2}, Lcom/android/server/pm/ApkChecksums;->verityHashForFile(Ljava/io/File;[B)[B

    move-result-object v5

    invoke-direct {v4, p0, v1, v5}, Landroid/content/pm/ApkChecksum;-><init>(Ljava/lang/String;I[B)V

    .line 595
    invoke-interface {p3, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_25} :catch_27
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_b .. :try_end_25} :catch_27
    .catch Ljava/security/DigestException; {:try_start_b .. :try_end_25} :catch_27

    .line 600
    nop

    .end local v2    # "generatedRootHash":[B
    goto :goto_2f

    .line 598
    :catch_27
    move-exception v1

    .line 599
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "ApkChecksums"

    const-string v3, "Error calculating WHOLE_MERKLE_ROOT_4K_SHA256"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 603
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2f
    :goto_2f
    const/4 v1, 0x2

    invoke-static {p3, p0, p1, p2, v1}, Lcom/android/server/pm/ApkChecksums;->calculateChecksumIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;II)V

    .line 604
    const/4 v1, 0x4

    invoke-static {p3, p0, p1, p2, v1}, Lcom/android/server/pm/ApkChecksums;->calculateChecksumIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;II)V

    .line 605
    const/16 v1, 0x8

    invoke-static {p3, p0, p1, p2, v1}, Lcom/android/server/pm/ApkChecksums;->calculateChecksumIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;II)V

    .line 606
    const/16 v1, 0x10

    invoke-static {p3, p0, p1, p2, v1}, Lcom/android/server/pm/ApkChecksums;->calculateChecksumIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;II)V

    .line 608
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/pm/ApkChecksums;->calculatePartialChecksumsIfRequested(Ljava/util/Map;Ljava/lang/String;Ljava/io/File;I)V

    .line 609
    return-void
.end method

.method public static isDigestOrDigestSignatureFile(Ljava/io/File;)Z
    .registers 3
    .param p0, "file"    # Ljava/io/File;

    .line 197
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 198
    .local v0, "name":Ljava/lang/String;
    const-string v1, ".digests"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, ".signature"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    :cond_14
    goto :goto_17

    :cond_15
    const/4 v1, 0x0

    goto :goto_18

    :goto_17
    const/4 v1, 0x1

    :goto_18
    return v1
.end method

.method private static isRequired(IILjava/util/Map;)Z
    .registers 5
    .param p0, "type"    # I
    .param p1, "types"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;)Z"
        }
    .end annotation

    .line 613
    .local p2, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    and-int v0, p1, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 614
    return v1

    .line 616
    :cond_6
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 617
    return v1

    .line 619
    :cond_11
    const/4 v0, 0x1

    return v0
.end method

.method private static isTrusted([Landroid/content/pm/Signature;Ljava/util/Set;)Landroid/content/pm/Signature;
    .registers 7
    .param p0, "signatures"    # [Landroid/content/pm/Signature;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/content/pm/Signature;",
            "Ljava/util/Set<",
            "Landroid/content/pm/Signature;",
            ">;)",
            "Landroid/content/pm/Signature;"
        }
    .end annotation

    .line 639
    .local p1, "trusted":Ljava/util/Set;, "Ljava/util/Set<Landroid/content/pm/Signature;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 640
    return-object v0

    .line 642
    :cond_4
    array-length v1, p0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_15

    aget-object v3, p0, v2

    .line 643
    .local v3, "signature":Landroid/content/pm/Signature;
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 644
    return-object v3

    .line 643
    :cond_11
    nop

    .line 642
    .end local v3    # "signature":Landroid/content/pm/Signature;
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 647
    :cond_15
    return-object v0
.end method

.method private static synthetic lambda$processRequiredChecksums$0(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V
    .registers 7
    .param p0, "filesToChecksum"    # Ljava/util/List;
    .param p1, "result"    # Ljava/util/List;
    .param p2, "required"    # I
    .param p3, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;
    .param p4, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
    .param p5, "startTime"    # J

    .line 361
    invoke-static/range {p0 .. p6}, Lcom/android/server/pm/ApkChecksums;->processRequiredChecksums(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V

    .line 363
    return-void
.end method

.method private static needToWait(Ljava/io/File;ILjava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)Z
    .registers 11
    .param p0, "file"    # Ljava/io/File;
    .param p1, "types"    # I
    .param p3, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;",
            "Lcom/android/server/pm/ApkChecksums$Injector;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 542
    .local p2, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    const/4 v0, 0x1

    invoke-static {v0, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    const/4 v2, 0x0

    nop

    if-nez v1, :cond_3d

    .line 543
    const/4 v1, 0x2

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    nop

    if-nez v1, :cond_3d

    .line 544
    const/4 v1, 0x4

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    nop

    if-nez v1, :cond_3d

    .line 545
    const/16 v1, 0x8

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    nop

    if-nez v1, :cond_3d

    .line 546
    const/16 v1, 0x10

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    nop

    if-nez v1, :cond_3d

    .line 547
    const/16 v1, 0x20

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    nop

    if-nez v1, :cond_3d

    .line 548
    const/16 v1, 0x40

    invoke-static {v1, p1, p2}, Lcom/android/server/pm/ApkChecksums;->isRequired(IILjava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_3d

    .line 549
    return v2

    .line 552
    :cond_3d
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 553
    .local v1, "filePath":Ljava/lang/String;
    invoke-static {v1}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_48

    .line 554
    return v2

    .line 557
    :cond_48
    invoke-virtual {p3}, Lcom/android/server/pm/ApkChecksums$Injector;->getIncrementalManager()Landroid/os/incremental/IncrementalManager;

    move-result-object v3

    .line 558
    .local v3, "manager":Landroid/os/incremental/IncrementalManager;
    const-string v4, "ApkChecksums"

    if-nez v3, :cond_56

    .line 559
    const-string v0, "IncrementalManager is missing."

    invoke-static {v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    return v2

    .line 562
    :cond_56
    invoke-virtual {v3, v1}, Landroid/os/incremental/IncrementalManager;->openStorage(Ljava/lang/String;)Landroid/os/incremental/IncrementalStorage;

    move-result-object v5

    .line 563
    .local v5, "storage":Landroid/os/incremental/IncrementalStorage;
    if-nez v5, :cond_71

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IncrementalStorage is missing for a path on IncFs: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    return v2

    .line 568
    :cond_71
    invoke-virtual {v5, v1}, Landroid/os/incremental/IncrementalStorage;->isFileFullyLoaded(Ljava/lang/String;)Z

    move-result v2

    xor-int/2addr v0, v2

    return v0
.end method

.method private static processRequiredChecksums(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V
    .registers 26
    .param p2, "required"    # I
    .param p3, "onChecksumsReadyListener"    # Landroid/content/pm/IOnChecksumsReadyListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "injector"    # Lcom/android/server/pm/ApkChecksums$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "startTime"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;>;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/pm/ApkChecksum;",
            ">;>;I",
            "Landroid/content/pm/IOnChecksumsReadyListener;",
            "Lcom/android/server/pm/ApkChecksums$Injector;",
            "J)V"
        }
    .end annotation

    .line 349
    .local p0, "filesToChecksum":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/io/File;>;>;"
    .local p1, "result":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;>;"
    move-object/from16 v9, p0

    move/from16 v10, p2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long v0, v0, p5

    const-wide/32 v2, 0x5265c00

    cmp-long v0, v0, v2

    if-ltz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    move v11, v0

    .line 350
    .local v11, "timeout":Z
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v0

    .line 351
    .local v12, "allChecksums":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApkChecksum;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v13

    move v14, v0

    .end local v0    # "i":I
    .local v13, "size":I
    .local v14, "i":I
    :goto_21
    const-string v15, "ApkChecksums"

    if-ge v14, v13, :cond_b2

    .line 352
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 353
    .local v7, "split":Ljava/lang/String;
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/io/File;

    .line 354
    .local v8, "file":Ljava/io/File;
    move-object/from16 v6, p1

    invoke-interface {v6, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/util/Map;

    .line 357
    .local v5, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    if-eqz v11, :cond_48

    if-eqz v10, :cond_49

    :cond_48
    goto :goto_53

    :cond_49
    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v11, v5

    move-object v13, v7

    move-object v14, v8

    goto :goto_9a

    .line 358
    :goto_53
    move-object/from16 v4, p4

    :try_start_55
    invoke-static {v8, v10, v5, v4}, Lcom/android/server/pm/ApkChecksums;->needToWait(Ljava/io/File;ILjava/util/Map;Lcom/android/server/pm/ApkChecksums$Injector;)Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 360
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/pm/ApkChecksums$Injector;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lcom/android/server/pm/ApkChecksums$$ExternalSyntheticLambda0;
    :try_end_61
    .catchall {:try_start_55 .. :try_end_61} :catchall_83

    move-object v1, v3

    move-object/from16 v2, p0

    move-object v9, v3

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v16, v11

    move-object v11, v5

    .end local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .local v11, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .local v16, "timeout":Z
    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v13, v7

    move-object v14, v8

    .end local v7    # "split":Ljava/lang/String;
    .end local v8    # "file":Ljava/io/File;
    .local v13, "split":Ljava/lang/String;
    .local v14, "file":Ljava/io/File;
    .local v17, "size":I
    .local v18, "i":I
    move-wide/from16 v7, p5

    :try_start_78
    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/ApkChecksums$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Ljava/util/List;ILandroid/content/pm/IOnChecksumsReadyListener;Lcom/android/server/pm/ApkChecksums$Injector;J)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v9, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 364
    return-void

    .line 370
    :catchall_81
    move-exception v0

    goto :goto_a2

    .end local v16    # "timeout":Z
    .end local v17    # "size":I
    .end local v18    # "i":I
    .restart local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .restart local v7    # "split":Ljava/lang/String;
    .restart local v8    # "file":Ljava/io/File;
    .local v11, "timeout":Z
    .local v13, "size":I
    .local v14, "i":I
    :catchall_83
    move-exception v0

    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v11, v5

    move-object v13, v7

    move-object v14, v8

    .end local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .end local v7    # "split":Ljava/lang/String;
    .end local v8    # "file":Ljava/io/File;
    .local v11, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .local v13, "split":Ljava/lang/String;
    .local v14, "file":Ljava/io/File;
    .restart local v16    # "timeout":Z
    .restart local v17    # "size":I
    .restart local v18    # "i":I
    goto :goto_a2

    .line 367
    .end local v16    # "timeout":Z
    .end local v17    # "size":I
    .end local v18    # "i":I
    .restart local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .restart local v7    # "split":Ljava/lang/String;
    .restart local v8    # "file":Ljava/io/File;
    .local v11, "timeout":Z
    .local v13, "size":I
    .local v14, "i":I
    :cond_8e
    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v11, v5

    move-object v13, v7

    move-object v14, v8

    .end local v5    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .end local v7    # "split":Ljava/lang/String;
    .end local v8    # "file":Ljava/io/File;
    .local v11, "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .local v13, "split":Ljava/lang/String;
    .local v14, "file":Ljava/io/File;
    .restart local v16    # "timeout":Z
    .restart local v17    # "size":I
    .restart local v18    # "i":I
    invoke-static {v13, v14, v10, v11}, Lcom/android/server/pm/ApkChecksums;->getRequiredApkChecksums(Ljava/lang/String;Ljava/io/File;ILjava/util/Map;)V

    .line 369
    :goto_9a
    invoke-interface {v11}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_a1
    .catchall {:try_start_78 .. :try_end_a1} :catchall_81

    .line 372
    goto :goto_a8

    .line 370
    :goto_a2
    nop

    .line 371
    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "Required checksum calculation error"

    invoke-static {v15, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 351
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v11    # "checksums":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/content/pm/ApkChecksum;>;"
    .end local v13    # "split":Ljava/lang/String;
    .end local v14    # "file":Ljava/io/File;
    :goto_a8
    add-int/lit8 v14, v18, 0x1

    move-object/from16 v9, p0

    move/from16 v11, v16

    move/from16 v13, v17

    .end local v18    # "i":I
    .local v14, "i":I
    goto/16 :goto_21

    .end local v16    # "timeout":Z
    .end local v17    # "size":I
    .local v11, "timeout":Z
    .local v13, "size":I
    :cond_b2
    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v18, v14

    .line 376
    .end local v11    # "timeout":Z
    .end local v13    # "size":I
    .end local v14    # "i":I
    .restart local v16    # "timeout":Z
    move-object/from16 v1, p3

    :try_start_ba
    invoke-interface {v1, v12}, Landroid/content/pm/IOnChecksumsReadyListener;->onChecksumsReady(Ljava/util/List;)V
    :try_end_bd
    .catch Landroid/os/RemoteException; {:try_start_ba .. :try_end_bd} :catch_be

    .line 379
    goto :goto_c4

    .line 377
    :catch_be
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 378
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {v15, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c4
    return-void
.end method

.method private static readChecksums(Ljava/io/File;)[Landroid/content/pm/Checksum;
    .registers 4
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 236
    .local v0, "is":Ljava/io/InputStream;
    :try_start_5
    invoke-static {v0}, Lcom/android/server/pm/ApkChecksums;->readChecksums(Ljava/io/InputStream;)[Landroid/content/pm/Checksum;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 237
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 236
    return-object v1

    .line 235
    :catchall_d
    move-exception v1

    :try_start_e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v1
.end method

.method public static readChecksums(Ljava/io/InputStream;)[Landroid/content/pm/Checksum;
    .registers 5
    .param p0, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 246
    .local v0, "dis":Ljava/io/DataInputStream;
    :try_start_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_19

    .line 249
    .local v1, "checksums":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/Checksum;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_b
    const/16 v3, 0x64

    if-ge v2, v3, :cond_1d

    .line 250
    :try_start_f
    invoke-static {v0}, Landroid/content/pm/Checksum;->readFromStream(Ljava/io/DataInputStream;)Landroid/content/pm/Checksum;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catch Ljava/io/EOFException; {:try_start_f .. :try_end_16} :catch_1b
    .catchall {:try_start_f .. :try_end_16} :catchall_19

    .line 249
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 245
    .end local v1    # "checksums":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/Checksum;>;"
    .end local v2    # "i":I
    :catchall_19
    move-exception v1

    goto :goto_2f

    .line 252
    .restart local v1    # "checksums":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/Checksum;>;"
    :catch_1b
    move-exception v2

    goto :goto_1f

    .line 249
    .restart local v2    # "i":I
    :cond_1d
    nop

    .line 254
    .end local v2    # "i":I
    nop

    .line 255
    :goto_1f
    :try_start_1f
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Landroid/content/pm/Checksum;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/content/pm/Checksum;
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_19

    .line 256
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 255
    return-object v2

    .line 245
    .end local v1    # "checksums":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/Checksum;>;"
    :goto_2f
    :try_start_2f
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_37
    throw v1
.end method

.method public static verifySignature([Landroid/content/pm/Checksum;[B)[Ljava/security/cert/Certificate;
    .registers 11
    .param p0, "checksums"    # [Landroid/content/pm/Checksum;
    .param p1, "signature"    # [B
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/io/IOException;,
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 268
    if-eqz p1, :cond_75

    array-length v0, p1

    const v1, 0x8c00

    if-gt v0, v1, :cond_75

    .line 273
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 274
    .local v0, "os":Ljava/io/ByteArrayOutputStream;
    :try_start_d
    invoke-static {v0, p0}, Lcom/android/server/pm/ApkChecksums;->writeChecksums(Ljava/io/OutputStream;[Landroid/content/pm/Checksum;)V

    .line 275
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_6b

    .line 276
    .local v1, "blob":[B
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 278
    .end local v0    # "os":Ljava/io/ByteArrayOutputStream;
    new-instance v0, Lsun/security/pkcs/PKCS7;

    invoke-direct {v0, p1}, Lsun/security/pkcs/PKCS7;-><init>([B)V

    .line 280
    .local v0, "pkcs7":Lsun/security/pkcs/PKCS7;
    invoke-virtual {v0}, Lsun/security/pkcs/PKCS7;->getCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v2

    .line 281
    .local v2, "certs":[Ljava/security/cert/Certificate;
    if-eqz v2, :cond_63

    array-length v3, v2

    if-eqz v3, :cond_63

    .line 285
    invoke-virtual {v0, v1}, Lsun/security/pkcs/PKCS7;->verify([B)[Lsun/security/pkcs/SignerInfo;

    move-result-object v3

    .line 286
    .local v3, "signerInfos":[Lsun/security/pkcs/SignerInfo;
    if-eqz v3, :cond_5b

    array-length v4, v3

    if-eqz v4, :cond_5b

    .line 290
    new-instance v4, Ljava/util/ArrayList;

    array-length v5, v3

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 291
    .local v4, "certificates":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/Certificate;>;"
    array-length v5, v3

    const/4 v6, 0x0

    :goto_36
    if-ge v6, v5, :cond_4e

    aget-object v7, v3, v6

    .line 292
    .local v7, "signerInfo":Lsun/security/pkcs/SignerInfo;
    invoke-virtual {v7, v0}, Lsun/security/pkcs/SignerInfo;->getCertificateChain(Lsun/security/pkcs/PKCS7;)Ljava/util/ArrayList;

    move-result-object v8

    .line 293
    .local v8, "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/X509Certificate;>;"
    if-eqz v8, :cond_46

    .line 297
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 291
    .end local v7    # "signerInfo":Lsun/security/pkcs/SignerInfo;
    .end local v8    # "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/X509Certificate;>;"
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    .line 294
    .restart local v7    # "signerInfo":Lsun/security/pkcs/SignerInfo;
    .restart local v8    # "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/X509Certificate;>;"
    :cond_46
    new-instance v5, Ljava/security/SignatureException;

    const-string v6, "Verification passed, but certification chain is empty."

    invoke-direct {v5, v6}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 300
    .end local v7    # "signerInfo":Lsun/security/pkcs/SignerInfo;
    .end local v8    # "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/X509Certificate;>;"
    :cond_4e
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Ljava/security/cert/Certificate;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/security/cert/Certificate;

    return-object v5

    .line 287
    .end local v4    # "certificates":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/security/cert/Certificate;>;"
    :cond_5b
    new-instance v4, Ljava/security/SignatureException;

    const-string v5, "Verification failed"

    invoke-direct {v4, v5}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 282
    .end local v3    # "signerInfos":[Lsun/security/pkcs/SignerInfo;
    :cond_63
    new-instance v3, Ljava/security/SignatureException;

    const-string v4, "Signature missing certificates"

    invoke-direct {v3, v4}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 273
    .end local v1    # "blob":[B
    .end local v2    # "certs":[Ljava/security/cert/Certificate;
    .local v0, "os":Ljava/io/ByteArrayOutputStream;
    :catchall_6b
    move-exception v1

    :try_start_6c
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_74

    :catchall_70
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_74
    throw v1

    .line 269
    .end local v0    # "os":Ljava/io/ByteArrayOutputStream;
    :cond_75
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Invalid signature"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static verityHashForFile(Ljava/io/File;[B)[B
    .registers 7
    .param p0, "file"    # Ljava/io/File;
    .param p1, "rootHash"    # [B

    .line 684
    const/16 v0, 0x100

    :try_start_2
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 685
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 686
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 687
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 688
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 689
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 690
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 691
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 692
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 693
    const/16 v2, 0xd0

    .line 696
    .local v2, "padding":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2b
    const/16 v4, 0xd0

    if-ge v3, v4, :cond_37

    .line 697
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 696
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 705
    .end local v0    # "buffer":Ljava/nio/ByteBuffer;
    .end local v2    # "padding":I
    .end local v3    # "i":I
    :catch_35
    move-exception v0

    goto :goto_49

    .line 696
    .restart local v0    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v2    # "padding":I
    .restart local v3    # "i":I
    :cond_37
    nop

    .line 700
    .end local v3    # "i":I
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 702
    const-string v1, "SHA256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 703
    .local v1, "md":Ljava/security/MessageDigest;
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update(Ljava/nio/ByteBuffer;)V

    .line 704
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3
    :try_end_48
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_48} :catch_35

    return-object v3

    .line 705
    .end local v0    # "buffer":Ljava/nio/ByteBuffer;
    .end local v1    # "md":Ljava/security/MessageDigest;
    .end local v2    # "padding":I
    :goto_49
    nop

    .line 706
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v1, "ApkChecksums"

    const-string v2, "Device does not support MessageDigest algorithm"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 707
    const/4 v1, 0x0

    return-object v1
.end method

.method public static writeChecksums(Ljava/io/OutputStream;[Landroid/content/pm/Checksum;)V
    .registers 6
    .param p0, "os"    # Ljava/io/OutputStream;
    .param p1, "checksums"    # [Landroid/content/pm/Checksum;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 228
    .local v0, "dos":Ljava/io/DataOutputStream;
    :try_start_5
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_13

    aget-object v3, p1, v2

    .line 229
    .local v3, "checksum":Landroid/content/pm/Checksum;
    invoke-static {v0, v3}, Landroid/content/pm/Checksum;->writeToStream(Ljava/io/DataOutputStream;Landroid/content/pm/Checksum;)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_11

    .line 228
    .end local v3    # "checksum":Landroid/content/pm/Checksum;
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 227
    :catchall_11
    move-exception v1

    goto :goto_17

    .line 231
    :cond_13
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 232
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    return-void

    .line 227
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    :goto_17
    :try_start_17
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v1
.end method
