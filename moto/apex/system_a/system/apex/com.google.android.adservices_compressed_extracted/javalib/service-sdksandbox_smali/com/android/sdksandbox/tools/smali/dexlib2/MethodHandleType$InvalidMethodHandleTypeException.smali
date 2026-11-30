.class public Lcom/android/sdksandbox/tools/smali/dexlib2/MethodHandleType$InvalidMethodHandleTypeException;
.super Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;
.source "MethodHandleType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/MethodHandleType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidMethodHandleTypeException"
.end annotation


# instance fields
.field private final methodHandleType:I


# direct methods
.method public constructor <init>(I)V
    .registers 4

    .line 99
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Invalid method handle type: %d"

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/MethodHandleType$InvalidMethodHandleTypeException;->methodHandleType:I

    return-void
.end method
