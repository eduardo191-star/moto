.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatCDexFile;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OatCDexFile"
.end annotation


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;[BI)V
    .registers 4

    .line 243
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetopcodes(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BI)V

    return-void
.end method
