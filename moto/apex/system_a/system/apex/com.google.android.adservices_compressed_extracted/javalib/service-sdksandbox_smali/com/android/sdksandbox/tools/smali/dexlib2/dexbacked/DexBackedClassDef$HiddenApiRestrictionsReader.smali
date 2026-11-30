.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;
.super Ljava/lang/Object;
.source "DexBackedClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HiddenApiRestrictionsReader"
.end annotation


# instance fields
.field private final startOffset:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;I)V
    .registers 3

    .line 562
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 563
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;->startOffset:I

    return-void
.end method
