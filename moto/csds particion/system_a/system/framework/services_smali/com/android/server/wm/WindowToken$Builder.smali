.class Lcom/android/server/wm/WindowToken$Builder;
.super Ljava/lang/Object;
.source "WindowToken.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/WindowToken;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field private mDisplayContent:Lcom/android/server/wm/DisplayContent;

.field private mFromClientToken:Z

.field private mOptions:Landroid/os/Bundle;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mOwnerCanManageAppTokens:Z

.field private mPersistOnEmpty:Z

.field private mRoundedCornerOverlay:Z

.field private final mService:Lcom/android/server/wm/WindowManagerService;

.field private final mToken:Landroid/os/IBinder;

.field private final mType:I


# direct methods
.method constructor <init>(Lcom/android/server/wm/WindowManagerService;Landroid/os/IBinder;I)V
    .registers 4
    .param p1, "service"    # Lcom/android/server/wm/WindowManagerService;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "type"    # I

    .line 799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 800
    iput-object p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mService:Lcom/android/server/wm/WindowManagerService;

    .line 801
    iput-object p2, p0, Lcom/android/server/wm/WindowToken$Builder;->mToken:Landroid/os/IBinder;

    .line 802
    iput p3, p0, Lcom/android/server/wm/WindowToken$Builder;->mType:I

    .line 803
    return-void
.end method


# virtual methods
.method build()Lcom/android/server/wm/WindowToken;
    .registers 12

    .line 842
    new-instance v10, Lcom/android/server/wm/WindowToken;

    iget-object v1, p0, Lcom/android/server/wm/WindowToken$Builder;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, p0, Lcom/android/server/wm/WindowToken$Builder;->mToken:Landroid/os/IBinder;

    iget v3, p0, Lcom/android/server/wm/WindowToken$Builder;->mType:I

    iget-boolean v4, p0, Lcom/android/server/wm/WindowToken$Builder;->mPersistOnEmpty:Z

    iget-object v5, p0, Lcom/android/server/wm/WindowToken$Builder;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-boolean v6, p0, Lcom/android/server/wm/WindowToken$Builder;->mOwnerCanManageAppTokens:Z

    iget-boolean v7, p0, Lcom/android/server/wm/WindowToken$Builder;->mRoundedCornerOverlay:Z

    iget-boolean v8, p0, Lcom/android/server/wm/WindowToken$Builder;->mFromClientToken:Z

    iget-object v9, p0, Lcom/android/server/wm/WindowToken$Builder;->mOptions:Landroid/os/Bundle;

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wm/WindowToken;-><init>(Lcom/android/server/wm/WindowManagerService;Landroid/os/IBinder;IZLcom/android/server/wm/DisplayContent;ZZZLandroid/os/Bundle;)V

    return-object v10
.end method

.method setDisplayContent(Lcom/android/server/wm/DisplayContent;)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "dc"    # Lcom/android/server/wm/DisplayContent;

    .line 813
    iput-object p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 814
    return-object p0
.end method

.method setFromClientToken(Z)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "fromClientToken"    # Z

    .line 831
    iput-boolean p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mFromClientToken:Z

    .line 832
    return-object p0
.end method

.method setOptions(Landroid/os/Bundle;)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "options"    # Landroid/os/Bundle;

    .line 837
    iput-object p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mOptions:Landroid/os/Bundle;

    .line 838
    return-object p0
.end method

.method setOwnerCanManageAppTokens(Z)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "ownerCanManageAppTokens"    # Z

    .line 819
    iput-boolean p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mOwnerCanManageAppTokens:Z

    .line 820
    return-object p0
.end method

.method setPersistOnEmpty(Z)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "persistOnEmpty"    # Z

    .line 807
    iput-boolean p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mPersistOnEmpty:Z

    .line 808
    return-object p0
.end method

.method setRoundedCornerOverlay(Z)Lcom/android/server/wm/WindowToken$Builder;
    .registers 2
    .param p1, "roundedCornerOverlay"    # Z

    .line 825
    iput-boolean p1, p0, Lcom/android/server/wm/WindowToken$Builder;->mRoundedCornerOverlay:Z

    .line 826
    return-object p0
.end method
