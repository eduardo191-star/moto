.class public Landroid/net/http/internal/org/chromium/base/PackageUtils;
.super Ljava/lang/Object;
.source "PackageUtils.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DEFAULT_ASSISTANT_SETTING:Ljava/lang/String; = "assistant"

.field private static final blacklist HEX_CHAR_LOOKUP:[C

.field private static final blacklist TAG:Ljava/lang/String; = "PackageUtils"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 32
    nop

    .line 35
    const-string v0, "0123456789ABCDEF"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/PackageUtils;->HEX_CHAR_LOOKUP:[C

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    return-void
.end method

.method static blacklist byteArrayToHexString([B)Ljava/lang/String;
    .registers 5
    .param p0, "byteArray"    # [B

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, -0x1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 211
    .local v0, "hexString":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    array-length v2, p0

    if-ge v1, v2, :cond_33

    .line 212
    sget-object v2, Landroid/net/http/internal/org/chromium/base/PackageUtils;->HEX_CHAR_LOOKUP:[C

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xf0

    ushr-int/lit8 v3, v3, 0x4

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 213
    sget-object v2, Landroid/net/http/internal/org/chromium/base/PackageUtils;->HEX_CHAR_LOOKUP:[C

    aget-byte v3, p0, v1

    and-int/lit8 v3, v3, 0xf

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_30

    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 211
    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 216
    .end local v1    # "i":I
    :cond_33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist computeCertSignatureSha256ForPackage(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "packageName"    # Ljava/lang/String;

    .line 160
    const/high16 v0, 0x8000000

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 162
    .local v0, "pi":Landroid/content/pm/PackageInfo;
    const/4 v1, 0x0

    if-eqz v0, :cond_3c

    iget-object v2, v0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-nez v2, :cond_e

    goto :goto_3c

    .line 165
    :cond_e
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v2}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v2

    .line 166
    .local v2, "signatures":[Landroid/content/pm/Signature;
    if-eqz v2, :cond_3b

    array-length v3, v2

    if-nez v3, :cond_1a

    goto :goto_3b

    .line 171
    :cond_1a
    :try_start_1a
    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 173
    .local v3, "messageDigest":Ljava/security/MessageDigest;
    array-length v4, v2

    add-int/lit8 v4, v4, -0x1

    aget-object v4, v2, v4

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    .line 174
    .local v4, "digest":[B
    invoke-static {v4}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v1
    :try_end_31
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1a .. :try_end_31} :catch_32

    return-object v1

    .line 175
    .end local v3    # "messageDigest":Ljava/security/MessageDigest;
    .end local v4    # "digest":[B
    :catch_32
    move-exception v3

    .line 176
    .local v3, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v4, "PackageUtils"

    const-string v5, "Unable to hash host app signature"

    invoke-static {v4, v5, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    .end local v3    # "e":Ljava/security/NoSuchAlgorithmException;
    return-object v1

    .line 167
    :cond_3b
    :goto_3b
    return-object v1

    .line 163
    .end local v2    # "signatures":[Landroid/content/pm/Signature;
    :cond_3c
    :goto_3c
    return-object v1
.end method

.method public static blacklist getApplicationPackageInfo(I)Landroid/content/pm/PackageInfo;
    .registers 3
    .param p0, "flags"    # I

    .line 76
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getHostPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 77
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->maybeWorkAroundWebViewPackageVisibility()V

    .line 80
    :cond_11
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApkInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 81
    .local v0, "ret":Landroid/content/pm/PackageInfo;
    nop

    .line 82
    return-object v0
.end method

.method public static blacklist getCertificateSHA256FingerprintForPackage(Ljava/lang/String;)Ljava/util/List;
    .registers 13
    .param p0, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 131
    const/16 v0, 0x40

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 133
    .local v0, "packageInfo":Landroid/content/pm/PackageInfo;
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 135
    :cond_a
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v3, v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 137
    .local v2, "fingerprints":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v3, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v4, :cond_52

    aget-object v6, v3, v5

    .line 138
    .local v6, "signature":Landroid/content/pm/Signature;
    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v6}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 139
    .local v7, "input":Ljava/io/InputStream;
    const/4 v8, 0x0

    .line 141
    .local v8, "hexString":Ljava/lang/String;
    :try_start_24
    const-string v9, "X509"

    .line 143
    invoke-static {v9}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v9

    check-cast v9, Ljava/security/cert/X509Certificate;

    .line 144
    .local v9, "certificate":Ljava/security/cert/X509Certificate;
    const-string v10, "SHA256"

    .line 146
    invoke-static {v10}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v10

    .line 147
    invoke-virtual {v9}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v10

    .line 145
    invoke-static {v10}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v10
    :try_end_42
    .catch Ljava/security/cert/CertificateException; {:try_start_24 .. :try_end_42} :catch_49
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_24 .. :try_end_42} :catch_49

    .line 151
    .end local v8    # "hexString":Ljava/lang/String;
    .end local v9    # "certificate":Ljava/security/cert/X509Certificate;
    .local v10, "hexString":Ljava/lang/String;
    nop

    .line 153
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .end local v6    # "signature":Landroid/content/pm/Signature;
    .end local v7    # "input":Ljava/io/InputStream;
    .end local v10    # "hexString":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 148
    .restart local v6    # "signature":Landroid/content/pm/Signature;
    .restart local v7    # "input":Ljava/io/InputStream;
    .restart local v8    # "hexString":Ljava/lang/String;
    :catch_49
    move-exception v3

    .line 149
    .local v3, "e":Ljava/security/GeneralSecurityException;
    const-string v4, "PackageUtils"

    const-string v5, "Exception"

    invoke-static {v4, v5, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 150
    return-object v1

    .line 156
    .end local v3    # "e":Ljava/security/GeneralSecurityException;
    .end local v6    # "signature":Landroid/content/pm/Signature;
    .end local v7    # "input":Ljava/io/InputStream;
    .end local v8    # "hexString":Ljava/lang/String;
    :cond_52
    return-object v2
.end method

.method public static blacklist getDefaultAssistantPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    .line 188
    nop

    .line 189
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "assistant"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    .local v0, "defaultAssistantSetting":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/PackageUtils$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_2c

    .line 194
    :cond_15
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 195
    .local v2, "splitSetting":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_2b

    const/4 v3, 0x0

    aget-object v4, v2, v3

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/base/PackageUtils$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2b

    .line 196
    aget-object v1, v2, v3

    return-object v1

    .line 199
    :cond_2b
    return-object v1

    .line 191
    .end local v2    # "splitSetting":[Ljava/lang/String;
    :cond_2c
    :goto_2c
    return-object v1
.end method

.method public static blacklist getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "flags"    # I

    .line 41
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 43
    .local v0, "pm":Landroid/content/pm/PackageManager;
    :try_start_8
    invoke-virtual {v0, p0, p1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_c} :catch_d

    return-object v1

    .line 44
    :catch_d
    move-exception v1

    .line 45
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const/4 v2, 0x0

    return-object v2
.end method

.method public static blacklist getPackageVersion(Ljava/lang/String;)I
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;

    .line 57
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 58
    .local v0, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v0, :cond_a

    iget v1, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    return v1

    .line 59
    :cond_a
    const/4 v1, -0x1

    return v1
.end method

.method public static blacklist isPackageInstalled(Ljava/lang/String;)Z
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;

    .line 69
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public static blacklist maybeWorkAroundWebViewPackageVisibility()V
    .registers 4

    .line 102
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_7

    .line 104
    return-void

    .line 108
    :cond_7
    :try_start_7
    const-string v0, "android.webkit.WebViewUpdateService"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 109
    .local v0, "wvus":Ljava/lang/Class;
    const-string v1, "getCurrentWebViewPackageName"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 111
    .local v1, "getWebViewPackageName":Ljava/lang/reflect/Method;
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1c} :catch_1e

    .line 116
    nop

    .end local v0    # "wvus":Ljava/lang/Class;
    .end local v1    # "getWebViewPackageName":Ljava/lang/reflect/Method;
    goto :goto_26

    .line 112
    :catch_1e
    move-exception v0

    .line 115
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "PackageUtils"

    const-string v2, "maybeWorkAroundWebViewPackageVisibility failed"

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 117
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_26
    return-void
.end method

.method public static blacklist packageVersionCode(Landroid/content/pm/PackageInfo;)J
    .registers 3
    .param p0, "pi"    # Landroid/content/pm/PackageInfo;

    .line 90
    nop

    .line 91
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0
.end method
