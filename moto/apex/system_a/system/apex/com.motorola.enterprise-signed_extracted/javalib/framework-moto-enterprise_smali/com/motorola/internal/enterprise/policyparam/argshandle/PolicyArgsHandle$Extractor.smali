.class public Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;
.super Ljava/lang/Object;
.source "PolicyArgsHandle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Extractor"
.end annotation


# instance fields
.field private final blacklist mBundle:Landroid/os/Bundle;

.field private blacklist mCurrentParam:I

.field private final blacklist mParamCount:I


# direct methods
.method private constructor blacklist <init>(Landroid/os/Bundle;)V
    .registers 2

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput-object p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mBundle:Landroid/os/Bundle;

    .line 187
    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result p1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mParamCount:I

    const/4 p1, 0x0

    .line 188
    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mCurrentParam:I

    return-void
.end method

.method public static whitelist fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;
    .registers 2

    .line 197
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;-><init>(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public whitelist dequeue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()TT;"
        }
    .end annotation

    .line 210
    :try_start_0
    iget v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mCurrentParam:I

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mParamCount:I

    if-ge v0, v1, :cond_17

    .line 211
    iget-object v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mBundle:Landroid/os/Bundle;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 212
    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mCurrentParam:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->mCurrentParam:I
    :try_end_16
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_16} :catch_19
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_16} :catch_19

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    return-object v0

    .line 217
    :catch_19
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string v0, "Invalid use of dequeue in PolicyArgsHandle"

    invoke-direct {p0, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
