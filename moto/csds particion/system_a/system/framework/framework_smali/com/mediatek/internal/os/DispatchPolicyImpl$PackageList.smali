.class public Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;
.super Ljava/lang/Object;
.source "DispatchPolicyImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/os/DispatchPolicyImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "PackageList"
.end annotation


# static fields
.field private static final blacklist CONFIG_FILE:Ljava/lang/String; = "/vendor/etc/app32_boost.json"

.field private static final blacklist DEBUG:Z = false

.field private static final blacklist PACKAGE_LIST:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 115
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;->PACKAGE_LIST:Ljava/util/HashSet;

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "load "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/mediatek/internal/os/DispatchPolicyImpl;->-$$Nest$sfgetAPP32_BOOST_CONFIG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/vendor/etc/app32_boost.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "app32_boost"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :try_start_2f
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 124
    .local v0, "fis":Ljava/io/FileInputStream;
    new-instance v1, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;-><init>(Ljava/io/InputStreamReader;)V

    .line 125
    .local v1, "loader":Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;
    sget-object v3, Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;->PACKAGE_LIST:Ljava/util/HashSet;

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;->load(Ljava/util/HashSet;)V
    :try_end_45
    .catch Ljava/io/FileNotFoundException; {:try_start_2f .. :try_end_45} :catch_4d
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_45} :catch_46
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2f .. :try_end_45} :catch_46

    .end local v0    # "fis":Ljava/io/FileInputStream;
    .end local v1    # "loader":Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;
    goto :goto_53

    .line 128
    :catch_46
    move-exception v0

    .line 129
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "cannot read config"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_54

    .line 126
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_4d
    move-exception v0

    .line 127
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v1, "config not found"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    :goto_53
    nop

    .line 136
    :goto_54
    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist find(Ljava/lang/String;)Z
    .registers 2
    .param p0, "packageName"    # Ljava/lang/String;

    .line 145
    sget-object v0, Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;->PACKAGE_LIST:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
