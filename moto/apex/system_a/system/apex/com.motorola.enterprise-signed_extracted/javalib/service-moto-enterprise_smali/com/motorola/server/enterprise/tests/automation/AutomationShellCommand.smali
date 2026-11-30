.class public Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;
.super Landroid/os/ShellCommand;
.source "AutomationShellCommand.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

.field public mWidgetManager:Landroid/appwidget/AppWidgetManager;

.field private pw:Ljava/io/PrintWriter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    const-class v0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;Landroid/content/Context;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 37
    iput-object p2, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    .line 38
    invoke-static {p2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mWidgetManager:Landroid/appwidget/AppWidgetManager;

    return-void
.end method

.method private helpCustomization()V
    .registers 1

    .line 151
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpKeyRemappingPolicy()V

    .line 152
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpDeleteWidget()V

    .line 153
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpGetSHA256CertificatesCommand()V

    return-void
.end method

.method private helpDeleteWidget()V
    .registers 2

    .line 166
    const-string v0, "    delete-widget-provider <packagename>"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 167
    const-string v0, "    Returns the avaliable providers name of the given package.\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return-void
.end method

.method private helpGetSHA256CertificatesCommand()V
    .registers 2

    .line 171
    const-string v0, "    get-sha-256-certificate <packagename>"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 172
    const-string v0, "    Returns the sha-256 certificates of the given package.\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return-void
.end method

.method private helpKeyRemappingPolicy()V
    .registers 2

    .line 157
    const-string v0, "    customization-key-remapping"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 158
    const-string v0, "    Available Key Remapping policy commands:\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 159
    const-string v0, "        support-side-key"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 160
    const-string v0, "        Returns if the device has support to the side key.\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 161
    const-string v0, "        support-red-key"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 162
    const-string v0, "        Returns if the device has support to the red key.\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return-void
.end method

.method private isSecureHardware()Z
    .registers 1

    .line 176
    invoke-static {}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->isSecureHardware()Z

    move-result p0

    return p0
.end method

.method private newPrinter(Ljava/io/PrintWriter;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->pw:Ljava/io/PrintWriter;

    return-void
.end method

.method private onDeleteWidgetCommand(Ljava/lang/String;)I
    .registers 6

    .line 97
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->newPrinter(Ljava/io/PrintWriter;)V

    .line 98
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_70

    .line 102
    :try_start_e
    iget-object v1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_55

    .line 104
    iget-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mWidgetManager:Landroid/appwidget/AppWidgetManager;

    .line 105
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/appwidget/AppWidgetManager;->getInstalledProvidersForPackage(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    .line 106
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/appwidget/AppWidgetProviderInfo;

    .line 107
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    goto :goto_2d

    :cond_54
    return v0

    .line 111
    :cond_55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " it\'s not a valid package name"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_69} :catch_6a

    return v0

    .line 115
    :catch_6a
    const-string p1, "Exception when gets the provider info"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return v0

    .line 120
    :cond_70
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpDeleteWidget()V

    return v0
.end method

.method private onGetSHA256CertificatesCommand(Ljava/lang/String;)I
    .registers 6

    .line 125
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->newPrinter(Ljava/io/PrintWriter;)V

    .line 126
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3a

    .line 129
    iget-object v1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/motorola/server/enterprise/utils/CertificateUtils;->getSHA256Certificates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 130
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    goto :goto_18

    :cond_39
    return v0

    .line 136
    :cond_3a
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpGetSHA256CertificatesCommand()V

    return v0
.end method

.method private onKeyRemappingPolicyCommand(Ljava/lang/String;)I
    .registers 7

    .line 69
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->newPrinter(Ljava/io/PrintWriter;)V

    .line 70
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_a8

    .line 73
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, 0x235c927

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v2, :cond_38

    const v2, 0xbdbbe7c

    if-eq v1, v2, :cond_2e

    const v2, 0x58e53f25

    if-eq v1, v2, :cond_24

    goto :goto_42

    :cond_24
    const-string v1, "support-red-key"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    move p1, v4

    goto :goto_43

    :cond_2e
    const-string v1, "support-my-key"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    move p1, v3

    goto :goto_43

    :cond_38
    const-string v1, "support-side-key"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    move p1, v0

    goto :goto_43

    :cond_42
    :goto_42
    const/4 p1, -0x1

    :goto_43
    const-string v1, "not supported"

    const-string v2, "supported"

    if-eqz p1, :cond_8a

    if-eq p1, v4, :cond_6c

    if-eq p1, v3, :cond_4e

    goto :goto_a8

    .line 85
    :cond_4e
    iget-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    invoke-static {v3, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSpecialKeySupported(ILandroid/content/Context;)Z

    move-result p1

    .line 87
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The MyKey is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_61

    move-object v1, v2

    :cond_61
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return v0

    .line 80
    :cond_6c
    iget-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    invoke-static {v4, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSpecialKeySupported(ILandroid/content/Context;)Z

    move-result p1

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The red key is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_7f

    move-object v1, v2

    :cond_7f
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return v0

    .line 75
    :cond_8a
    iget-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSpecialKeySupported(ILandroid/content/Context;)Z

    move-result p1

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The side key is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_9d

    move-object v1, v2

    :cond_9d
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    return v0

    .line 92
    :cond_a8
    :goto_a8
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpKeyRemappingPolicy()V

    return v0
.end method

.method private print(Ljava/lang/String;)V
    .registers 2

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->pw:Ljava/io/PrintWriter;

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    .line 51
    :goto_7
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->isSecureHardware()Z

    move-result v3

    or-int/2addr v2, v3

    if-eqz v2, :cond_13

    .line 52
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 55
    :cond_13
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x21dcb4c8    # -2.94164001E18f

    const/4 v4, 0x2

    if-eq v2, v3, :cond_3c

    const v3, 0x852fcd3

    if-eq v2, v3, :cond_32

    const v3, 0x3d4a4d05

    if-eq v2, v3, :cond_28

    goto :goto_46

    :cond_28
    const-string v2, "get-sha-256-certificate"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    move v2, v4

    goto :goto_47

    :cond_32
    const-string v2, "customization-key-remapping"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    move v2, v0

    goto :goto_47

    :cond_3c
    const-string v2, "delete-widget-provider"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    move v2, v1

    goto :goto_47

    :cond_46
    :goto_46
    const/4 v2, -0x1

    :goto_47
    if-eqz v2, :cond_5b

    if-eq v2, v1, :cond_56

    if-eq v2, v4, :cond_51

    .line 63
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->onHelp()V

    return v0

    .line 61
    :cond_51
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->onGetSHA256CertificatesCommand(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 59
    :cond_56
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->onDeleteWidgetCommand(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 57
    :cond_5b
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->onKeyRemappingPolicyCommand(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public onHelp()V
    .registers 2

    .line 142
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->isSecureHardware()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 145
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->newPrinter(Ljava/io/PrintWriter;)V

    .line 146
    const-string v0, "Available commands:\n"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->print(Ljava/lang/String;)V

    .line 147
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;->helpCustomization()V

    return-void
.end method
