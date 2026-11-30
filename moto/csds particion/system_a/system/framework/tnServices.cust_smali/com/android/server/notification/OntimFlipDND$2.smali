.class Lcom/android/server/notification/OntimFlipDND$2;
.super Landroid/database/ContentObserver;
.source "OntimFlipDND.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/notification/OntimFlipDND;->initSettingsObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/notification/OntimFlipDND;

.field final synthetic val$resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/server/notification/OntimFlipDND;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/notification/OntimFlipDND;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/android/server/notification/OntimFlipDND$2;->this$0:Lcom/android/server/notification/OntimFlipDND;

    iput-object p3, p0, Lcom/android/server/notification/OntimFlipDND$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4
    .param p1, "selfChange"    # Z

    .line 131
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND$2;->this$0:Lcom/android/server/notification/OntimFlipDND;

    iget-object v1, p0, Lcom/android/server/notification/OntimFlipDND$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/android/server/notification/OntimFlipDND;->-$$Nest$mupdateSettings(Lcom/android/server/notification/OntimFlipDND;Landroid/content/ContentResolver;)V

    .line 132
    return-void
.end method
