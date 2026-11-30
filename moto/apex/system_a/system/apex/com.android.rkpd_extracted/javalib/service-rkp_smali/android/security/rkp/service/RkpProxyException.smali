.class public final Landroid/security/rkp/service/RkpProxyException;
.super Ljava/lang/Exception;
.source "RkpProxyException.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/security/rkp/service/RkpProxyException$ErrorCode;
    }
.end annotation


# static fields
.field public static final ERROR_PENDING_INTERNET_CONNECTIVITY:I = 0x2

.field public static final ERROR_PERMANENT:I = 0x3

.field public static final ERROR_REQUIRES_SECURITY_PATCH:I = 0x1

.field public static final ERROR_UNKNOWN:I


# instance fields
.field private final mError:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 3
    .param p1, "error"    # I
    .param p2, "message"    # Ljava/lang/String;

    .line 80
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 81
    iput p1, p0, Landroid/security/rkp/service/RkpProxyException;->mError:I

    .line 82
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "error"    # I
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "cause"    # Ljava/lang/Throwable;

    .line 91
    invoke-direct {p0, p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 92
    iput p1, p0, Landroid/security/rkp/service/RkpProxyException;->mError:I

    .line 93
    return-void
.end method

.method private errorString()Ljava/lang/String;
    .registers 3

    .line 114
    iget v0, p0, Landroid/security/rkp/service/RkpProxyException;->mError:I

    packed-switch v0, :pswitch_data_2e

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<Unknown error code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/security/rkp/service/RkpProxyException;->mError:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 122
    :pswitch_21
    const-string v0, "ERROR_PERMANENT"

    return-object v0

    .line 120
    :pswitch_24
    const-string v0, "ERROR_PENDING_INTERNET_CONNECTIVITY"

    return-object v0

    .line 118
    :pswitch_27
    const-string v0, "ERROR_REQUIRES_SECURITY_PATCH"

    return-object v0

    .line 116
    :pswitch_2a
    const-string v0, "ERROR_UNKNOWN"

    return-object v0

    nop

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
    .end packed-switch
.end method


# virtual methods
.method public getError()I
    .registers 2

    .line 100
    iget v0, p0, Landroid/security/rkp/service/RkpProxyException;->mError:I

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 3

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/security/rkp/service/RkpProxyException;->errorString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-super {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
