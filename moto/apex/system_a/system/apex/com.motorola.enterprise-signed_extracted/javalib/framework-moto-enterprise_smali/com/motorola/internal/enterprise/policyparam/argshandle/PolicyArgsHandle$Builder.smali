.class public Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
.super Ljava/lang/Object;
.source "PolicyArgsHandle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mBundle:Landroid/os/Bundle;

.field private blacklist mCurrentParam:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-void
.end method


# virtual methods
.method public whitelist enqueue(I)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 46
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 84
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 85
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue(Landroid/os/Parcelable;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 97
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 98
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 71
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue(Ljava/util/ArrayList;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 163
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue(Z)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 59
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue([B)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 136
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 137
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue([I)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 111
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue([Landroid/os/Parcelable;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 149
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 150
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist enqueue([Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;
    .registers 4

    .line 123
    iget-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    iget v1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 124
    iget p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mCurrentParam:I

    return-object p0
.end method

.method public whitelist exportPolicyArgs()Landroid/os/Bundle;
    .registers 1

    .line 176
    iget-object p0, p0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->mBundle:Landroid/os/Bundle;

    invoke-virtual {p0}, Landroid/os/Bundle;->deepCopy()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
