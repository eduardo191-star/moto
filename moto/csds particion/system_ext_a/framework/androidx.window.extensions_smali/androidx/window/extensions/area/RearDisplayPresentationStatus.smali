.class Landroidx/window/extensions/area/RearDisplayPresentationStatus;
.super Ljava/lang/Object;
.source "RearDisplayPresentationStatus.java"

# interfaces
.implements Landroidx/window/extensions/area/ExtensionWindowAreaStatus;


# instance fields
.field private final mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private final mWindowAreaStatus:I


# direct methods
.method constructor <init>(ILandroid/util/DisplayMetrics;)V
    .registers 3
    .param p1, "status"    # I
    .param p2, "displayMetrics"    # Landroid/util/DisplayMetrics;

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Landroidx/window/extensions/area/RearDisplayPresentationStatus;->mWindowAreaStatus:I

    .line 40
    iput-object p2, p0, Landroidx/window/extensions/area/RearDisplayPresentationStatus;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    .line 41
    return-void
.end method


# virtual methods
.method public getWindowAreaDisplayMetrics()Landroid/util/DisplayMetrics;
    .registers 2

    .line 60
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationStatus;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    return-object v0
.end method

.method public getWindowAreaStatus()I
    .registers 2

    .line 50
    iget v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationStatus;->mWindowAreaStatus:I

    return v0
.end method
