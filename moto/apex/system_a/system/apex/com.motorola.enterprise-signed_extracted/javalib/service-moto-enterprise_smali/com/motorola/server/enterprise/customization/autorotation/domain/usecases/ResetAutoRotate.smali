.class public Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;
.super Ljava/lang/Object;
.source "ResetAutoRotate.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ResetAutoRotate"


# instance fields
.field private final mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 3

    .line 33
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->resetAutoRotate()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_e

    :catch_6
    move-exception p0

    .line 35
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Error on reset auto rotate policy"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_e
    return-void
.end method
