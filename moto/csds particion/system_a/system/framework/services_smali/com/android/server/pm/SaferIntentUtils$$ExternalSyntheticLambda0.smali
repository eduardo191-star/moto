.class public final synthetic Lcom/android/server/pm/SaferIntentUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/util/Printer;


# direct methods
.method public synthetic constructor <init>(Landroid/util/Printer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/pm/SaferIntentUtils$$ExternalSyntheticLambda0;->f$0:Landroid/util/Printer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/pm/SaferIntentUtils$$ExternalSyntheticLambda0;->f$0:Landroid/util/Printer;

    check-cast p1, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;

    invoke-static {v0, p1}, Lcom/android/server/pm/SaferIntentUtils;->$r8$lambda$gJdmQcrrCcv7p5mhNEjl2keFjcI(Landroid/util/Printer;Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;)V

    return-void
.end method
