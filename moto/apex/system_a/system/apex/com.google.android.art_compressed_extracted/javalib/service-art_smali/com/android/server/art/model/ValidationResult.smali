.class public Lcom/android/server/art/model/ValidationResult;
.super Ljava/lang/Object;
.source "ValidationResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/ValidationResult$ValidationResultCode;
    }
.end annotation


# static fields
.field public static final FILENAME_MISMATCH:Ljava/lang/String; = "FILENAME_MISMATCH"

.field public static final INVALID_SDM_BAD_APK_SIGNATURE:Ljava/lang/String; = "INVALID_SDM_BAD_APK_SIGNATURE"

.field public static final INVALID_SDM_BAD_SDM_SIGNATURE:Ljava/lang/String; = "INVALID_SDM_BAD_SDM_SIGNATURE"

.field public static final INVALID_SDM_INVALID_ISA:Ljava/lang/String; = "INVALID_SDM_INVALID_ISA"

.field public static final INVALID_SDM_SIGNATURE_MISMATCH:Ljava/lang/String; = "INVALID_SDM_SIGNATURE_MISMATCH"

.field public static final RESULT_ACCEPTED:I = 0x0

.field public static final RESULT_SHOULD_DELETE_AND_CONTINUE:I = 0x2

.field public static final RESULT_SHOULD_FAIL:I = 0x3

.field public static final RESULT_UNRECOGNIZED:I = 0x1

.field public static final UNRECOGNIZED_PATH:Ljava/lang/String; = "UNRECOGNIZED_PATH"


# instance fields
.field private final mCode:I

.field private final mMessage:Ljava/lang/String;

.field private final mPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lcom/android/server/art/model/ValidationResult;->mPath:Ljava/lang/String;

    .line 114
    iput p2, p0, Lcom/android/server/art/model/ValidationResult;->mCode:I

    if-eqz p3, :cond_14

    .line 115
    const-string p1, "[%s] %s"

    filled-new-array {p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    iput-object p1, p0, Lcom/android/server/art/model/ValidationResult;->mMessage:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCode()I
    .registers 1

    .line 127
    iget p0, p0, Lcom/android/server/art/model/ValidationResult;->mCode:I

    return p0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/android/server/art/model/ValidationResult;->mMessage:Ljava/lang/String;

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/android/server/art/model/ValidationResult;->mPath:Ljava/lang/String;

    return-object p0
.end method
