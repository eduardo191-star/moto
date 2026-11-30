.class Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidatorHolder;
.super Ljava/lang/Object;
.source "FuturesGetChecked.java"


# static fields
.field static final BEST_VALIDATOR:Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 112
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidatorHolder;->getBestValidator()Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidator;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidatorHolder;->BEST_VALIDATOR:Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidator;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getBestValidator()Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidator;
    .registers 1

    .line 160
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked;->weakSetValidator()Lcom/android/x/ranging/com/google/common/util/concurrent/FuturesGetChecked$GetCheckedTypeValidator;

    move-result-object v0

    return-object v0
.end method
