.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2$1;
.super Ljava/lang/Object;
.source "OatFile.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;)V
    .registers 2

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 209
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2$1;->apply(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;)Ljava/lang/String;
    .registers 2

    .line 211
    iget-object p0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->entryName:Ljava/lang/String;

    return-object p0
.end method
