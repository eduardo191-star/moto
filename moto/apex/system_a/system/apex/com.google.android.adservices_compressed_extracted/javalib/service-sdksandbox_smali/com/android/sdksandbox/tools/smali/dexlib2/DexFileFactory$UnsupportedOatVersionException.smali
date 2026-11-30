.class public Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedOatVersionException;
.super Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;
.source "DexFileFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnsupportedOatVersionException"
.end annotation


# instance fields
.field public final oatFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V
    .registers 4

    .line 310
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Unsupported oat version: %d"

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 311
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$UnsupportedOatVersionException;->oatFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    return-void
.end method
