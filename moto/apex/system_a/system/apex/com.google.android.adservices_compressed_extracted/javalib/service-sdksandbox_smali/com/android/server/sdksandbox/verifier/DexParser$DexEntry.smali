.class public Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;
.super Ljava/lang/Object;
.source "DexParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/verifier/DexParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DexEntry"
.end annotation


# instance fields
.field private apkFile:Ljava/io/File;

.field private dexEntry:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->apkFile:Ljava/io/File;

    .line 59
    iput-object p2, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->dexEntry:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getApkFile()Ljava/io/File;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->apkFile:Ljava/io/File;

    return-object p0
.end method

.method public getDexEntry()Ljava/lang/String;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->dexEntry:Ljava/lang/String;

    return-object p0
.end method

.method public getEntryFilename()Ljava/lang/String;
    .registers 2

    .line 71
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->dexEntry:Ljava/lang/String;

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->apkFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;->dexEntry:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
