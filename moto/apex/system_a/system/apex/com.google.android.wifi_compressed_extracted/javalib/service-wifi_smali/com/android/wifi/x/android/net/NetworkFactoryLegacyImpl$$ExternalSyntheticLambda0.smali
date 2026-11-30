.class public final synthetic Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;

.field public final synthetic f$1:Landroid/net/NetworkRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl$$ExternalSyntheticLambda0;->f$1:Landroid/net/NetworkRequest;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl$$ExternalSyntheticLambda0;->f$1:Landroid/net/NetworkRequest;

    invoke-static {v0, p0}, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;->$r8$lambda$PpQ6s9rJmNkZeAQwb2IlatCeLNY(Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method
