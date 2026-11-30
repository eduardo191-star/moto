.class public Lcom/android/commands/svc/UsbCommand;
.super Lcom/android/commands/svc/Svc$Command;
.source "UsbCommand.java"


# static fields
.field private static final sUsbOperationCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/android/commands/svc/UsbCommand;->sUsbOperationCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 36
    const-string v0, "usb"

    invoke-direct {p0, v0}, Lcom/android/commands/svc/Svc$Command;-><init>(Ljava/lang/String;)V

    .line 37
    return-void
.end method


# virtual methods
.method public longHelp()Ljava/lang/String;
    .registers 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/commands/svc/UsbCommand;->shortHelp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nusage: svc usb setFunctions [function]\n         Set the current usb function. If function is blank, sets to charging.\n       svc usb setScreenUnlockedFunctions [function]\n         Sets the functions which, if the device was charging,\n         become current on screen unlock.\n         If function is blank, turn off this feature.\n       svc usb getFunctions\n         Gets the list of currently enabled functions\n         possible values of [function] are any of \'mtp\', \'ptp\', \'rndis\',\n         \'midi\', \'ncm (if supporting gadget hal v1.2)\'\n       svc usb resetUsbGadget\n         Reset usb gadget\n       svc usb getUsbSpeed\n         Gets current USB speed\n         possible values of USB speed are any of \'low speed\', \'full speed\',\n         \'high speed\', \'super speed\', \'super speed (10G)\',\n         \'super speed (20G)\', or higher (future extension)\n       svc usb getGadgetHalVersion\n         Gets current Gadget Hal Version\n         possible values of Hal version are any of \'unknown\', \'V1_0\', \'V1_1\',\n         \'V1_2\'\n       svc usb getUsbHalVersion\n         Gets current USB Hal Version\n         possible values of Hal version are any of \'unknown\', \'V1_0\', \'V1_1\',\n         \'V1_2\', \'V1_3\'\n       svc usb resetUsbPort [port number]\n         Reset the specified connected usb port\n         default: the first connected usb port\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public run([Ljava/lang/String;)V
    .registers 18
    .param p1, "args"    # [Ljava/lang/String;

    .line 85
    move-object/from16 v1, p1

    array-length v0, v1

    const/4 v2, 0x2

    if-lt v0, v2, :cond_2bd

    .line 86
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 87
    invoke-static {}, Landroid/app/ActivityThread;->systemMain()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v3

    .line 88
    .local v3, "context":Landroid/content/Context;
    const-class v0, Landroid/hardware/usb/UsbManager;

    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/hardware/usb/UsbManager;

    .line 89
    .local v4, "usbManager":Landroid/hardware/usb/UsbManager;
    const-string v0, "usb"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/hardware/usb/IUsbManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/usb/IUsbManager;

    move-result-object v5

    .line 92
    .local v5, "usbMgr":Landroid/hardware/usb/IUsbManager;
    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v6

    .line 93
    .local v6, "executor":Ljava/util/concurrent/Executor;
    new-instance v0, Lcom/android/commands/svc/UsbCommand$1;

    move-object/from16 v7, p0

    invoke-direct {v0, v7}, Lcom/android/commands/svc/UsbCommand$1;-><init>(Lcom/android/commands/svc/UsbCommand;)V

    move-object v8, v0

    .line 99
    .local v8, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "setFunctions"

    const/4 v9, 0x1

    aget-object v10, v1, v9

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v10, ""

    const/4 v11, 0x3

    const-string v12, "Error communicating with UsbManager: "

    if-eqz v0, :cond_9b

    .line 102
    :try_start_40
    array-length v0, v1

    if-lt v0, v11, :cond_46

    aget-object v0, v1, v2

    goto :goto_47

    :cond_46
    move-object v0, v10

    .line 103
    .local v0, "function":Ljava/lang/String;
    :goto_47
    const-string v9, "securevault"

    invoke-virtual {v0, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_57

    .line 104
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "Not authorized to set this function"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 105
    return-void

    .line 108
    :cond_57
    sget-object v9, Lcom/android/commands/svc/UsbCommand;->sUsbOperationCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v9

    .line 109
    .local v9, "operationId":I
    sget-object v13, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "setCurrentFunctions opId:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 110
    nop

    .line 111
    array-length v13, v1

    if-lt v13, v11, :cond_7b

    aget-object v10, v1, v2

    .line 110
    :cond_7b
    invoke-static {v10}, Landroid/hardware/usb/UsbManager;->usbFunctionsFromString(Ljava/lang/String;)J

    move-result-wide v10

    invoke-interface {v5, v10, v11, v9}, Landroid/hardware/usb/IUsbManager;->setCurrentFunctions(JI)V
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_82} :catch_83

    .line 114
    .end local v0    # "function":Ljava/lang/String;
    .end local v9    # "operationId":I
    goto :goto_9a

    .line 112
    :catch_83
    move-exception v0

    .line 113
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 115
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_9a
    return-void

    .line 116
    :cond_9b
    const-string v0, "getFunctions"

    aget-object v13, v1, v9

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 118
    :try_start_a5
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 119
    invoke-interface {v5}, Landroid/hardware/usb/IUsbManager;->getCurrentFunctions()J

    move-result-wide v9

    invoke-static {v9, v10}, Landroid/hardware/usb/UsbManager;->usbFunctionsToString(J)Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_b2
    .catch Landroid/os/RemoteException; {:try_start_a5 .. :try_end_b2} :catch_b3

    .line 122
    goto :goto_ca

    .line 120
    :catch_b3
    move-exception v0

    .line 121
    .restart local v0    # "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 123
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_ca
    return-void

    .line 124
    :cond_cb
    const-string v0, "setScreenUnlockedFunctions"

    aget-object v13, v1, v9

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 126
    nop

    .line 127
    :try_start_d6
    array-length v0, v1

    if-lt v0, v11, :cond_db

    aget-object v10, v1, v2

    .line 126
    :cond_db
    invoke-static {v10}, Landroid/hardware/usb/UsbManager;->usbFunctionsFromString(Ljava/lang/String;)J

    move-result-wide v9

    invoke-interface {v5, v9, v10}, Landroid/hardware/usb/IUsbManager;->setScreenUnlockedFunctions(J)V
    :try_end_e2
    .catch Landroid/os/RemoteException; {:try_start_d6 .. :try_end_e2} :catch_e3

    .line 130
    goto :goto_fa

    .line 128
    :catch_e3
    move-exception v0

    .line 129
    .restart local v0    # "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 131
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_fa
    return-void

    .line 132
    :cond_fb
    const-string v0, "resetUsbGadget"

    aget-object v10, v1, v9

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_123

    .line 134
    :try_start_105
    invoke-interface {v5}, Landroid/hardware/usb/IUsbManager;->resetUsbGadget()V
    :try_end_108
    .catch Landroid/os/RemoteException; {:try_start_105 .. :try_end_108} :catch_109

    .line 137
    goto :goto_122

    .line 135
    :catch_109
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 136
    .restart local v0    # "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 138
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_122
    return-void

    .line 139
    :cond_123
    const-string v0, "getUsbSpeed"

    aget-object v10, v1, v9

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_153

    .line 141
    :try_start_12d
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 142
    invoke-interface {v5}, Landroid/hardware/usb/IUsbManager;->getCurrentUsbSpeed()I

    move-result v2

    invoke-static {v2}, Landroid/hardware/usb/UsbManager;->usbSpeedToBandwidth(I)I

    move-result v2

    .line 141
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(I)V
    :try_end_13a
    .catch Landroid/os/RemoteException; {:try_start_12d .. :try_end_13a} :catch_13b

    .line 145
    goto :goto_152

    .line 143
    :catch_13b
    move-exception v0

    .line 144
    .restart local v0    # "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 146
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_152
    return-void

    .line 147
    :cond_153
    const-string v0, "getGadgetHalVersion"

    aget-object v10, v1, v9

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_183

    .line 149
    :try_start_15d
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 151
    invoke-interface {v5}, Landroid/hardware/usb/IUsbManager;->getGadgetHalVersion()I

    move-result v2

    .line 150
    invoke-static {v2}, Landroid/hardware/usb/UsbManager;->usbGadgetHalVersionToString(I)Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_16a
    .catch Landroid/os/RemoteException; {:try_start_15d .. :try_end_16a} :catch_16b

    .line 154
    goto :goto_182

    .line 152
    :catch_16b
    move-exception v0

    .line 153
    .restart local v0    # "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 155
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_182
    return-void

    .line 156
    :cond_183
    const-string v0, "getUsbHalVersion"

    aget-object v10, v1, v9

    invoke-virtual {v0, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e1

    .line 158
    :try_start_18d
    invoke-interface {v5}, Landroid/hardware/usb/IUsbManager;->getUsbHalVersion()I

    move-result v0

    .line 160
    .local v0, "version":I
    const/16 v2, 0xd

    if-ne v0, v2, :cond_19d

    .line 161
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "V1_3"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1c8

    .line 162
    :cond_19d
    const/16 v2, 0xc

    if-ne v0, v2, :cond_1a9

    .line 163
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "V1_2"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1c8

    .line 164
    :cond_1a9
    const/16 v2, 0xb

    if-ne v0, v2, :cond_1b5

    .line 165
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "V1_1"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1c8

    .line 166
    :cond_1b5
    const/16 v2, 0xa

    if-ne v0, v2, :cond_1c1

    .line 167
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "V1_0"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1c8

    .line 169
    :cond_1c1
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "unknown"

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_1c8
    .catch Landroid/os/RemoteException; {:try_start_18d .. :try_end_1c8} :catch_1c9

    .line 173
    .end local v0    # "version":I
    :goto_1c8
    goto :goto_1e0

    .line 171
    :catch_1c9
    move-exception v0

    .line 172
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 174
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1e0
    return-void

    .line 175
    :cond_1e1
    const-string v0, "resetUsbPort"

    aget-object v9, v1, v9

    invoke-virtual {v0, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2bf

    .line 177
    :try_start_1eb
    array-length v0, v1

    const/4 v9, -0x1

    if-lt v0, v11, :cond_1f6

    aget-object v0, v1, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1f7

    :cond_1f6
    move v0, v9

    .line 178
    .local v0, "portNum":I
    :goto_1f7
    const/4 v2, 0x0

    .line 179
    .local v2, "port":Landroid/hardware/usb/UsbPort;
    const/4 v10, 0x0

    .line 180
    .local v10, "portStatus":Landroid/hardware/usb/UsbPortStatus;
    invoke-virtual {v4}, Landroid/hardware/usb/UsbManager;->getPorts()Ljava/util/List;

    move-result-object v11

    .line 181
    .local v11, "ports":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/usb/UsbPort;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    .line 183
    .local v13, "numPorts":I
    if-lez v13, :cond_29d

    .line 184
    if-eq v0, v9, :cond_238

    if-ge v0, v13, :cond_238

    .line 185
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/usb/UsbPort;

    invoke-virtual {v9}, Landroid/hardware/usb/UsbPort;->getStatus()Landroid/hardware/usb/UsbPortStatus;

    move-result-object v9

    move-object v10, v9

    .line 186
    invoke-virtual {v10}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_271

    .line 187
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/usb/UsbPort;

    move-object v2, v9

    .line 188
    sget-object v9, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Get the USB port: port"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_271

    .line 192
    :cond_238
    const/4 v0, 0x0

    :goto_239
    if-ge v0, v13, :cond_271

    .line 193
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/usb/UsbPort;

    invoke-virtual {v9}, Landroid/hardware/usb/UsbPort;->getStatus()Landroid/hardware/usb/UsbPortStatus;

    move-result-object v9

    .line 194
    .local v9, "status":Landroid/hardware/usb/UsbPortStatus;
    invoke-virtual {v9}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v14

    if-eqz v14, :cond_26c

    .line 195
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/hardware/usb/UsbPort;

    move-object v2, v14

    .line 196
    move-object v10, v9

    .line 197
    sget-object v14, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Use the default USB port: port"

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 199
    goto :goto_271

    .line 192
    .end local v9    # "status":Landroid/hardware/usb/UsbPortStatus;
    :cond_26c
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p1

    goto :goto_239

    .line 203
    :cond_271
    :goto_271
    if-eqz v2, :cond_295

    invoke-virtual {v10}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_295

    .line 204
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Reset the USB port: port"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2, v6, v8}, Landroid/hardware/usb/UsbPort;->resetUsbPort(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    goto :goto_2a4

    .line 208
    :cond_295
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "There is no available reset USB port"

    invoke-virtual {v1, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2a4

    .line 212
    :cond_29d
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "No USB ports"

    invoke-virtual {v1, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2a4
    .catch Ljava/lang/Exception; {:try_start_1eb .. :try_end_2a4} :catch_2a5

    .line 216
    .end local v0    # "portNum":I
    .end local v2    # "port":Landroid/hardware/usb/UsbPort;
    .end local v10    # "portStatus":Landroid/hardware/usb/UsbPortStatus;
    .end local v11    # "ports":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/usb/UsbPort;>;"
    .end local v13    # "numPorts":I
    :goto_2a4
    goto :goto_2bc

    .line 214
    :catch_2a5
    move-exception v0

    .line 215
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 217
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2bc
    return-void

    .line 85
    .end local v3    # "context":Landroid/content/Context;
    .end local v4    # "usbManager":Landroid/hardware/usb/UsbManager;
    .end local v5    # "usbMgr":Landroid/hardware/usb/IUsbManager;
    .end local v6    # "executor":Ljava/util/concurrent/Executor;
    .end local v8    # "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    :cond_2bd
    move-object/from16 v7, p0

    .line 220
    :cond_2bf
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual/range {p0 .. p0}, Lcom/android/commands/svc/UsbCommand;->longHelp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 221
    return-void
.end method

.method public shortHelp()Ljava/lang/String;
    .registers 2

    .line 46
    const-string v0, "Control Usb state"

    return-object v0
.end method
