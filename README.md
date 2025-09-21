## 1.Macos 重启后 jetbrains 的软件显示未激活
<img src="images/idea.png" alt="idea" height="200" />

### 1.1 改 [com.crack.agent.injection.launch.zsh](agents/com.crack.agent.injection.launch.zsh) 中 vmoptions 文件路径
#### 改成你自己的 ja-netfilter 目录 vmoptions 文件  
![img.png](images/img.png)  
#### 自己需要用到那个 jetbrains 的软件就改那个  
![img_1.png](images/img_1.png)  

### 1.2 将 [com.crack.agent.injection.launch.zsh](agents/com.crack.agent.injection.launch.zsh) 文件放到 /usr/local/scripts 目录下
###### 注意: com.crack.agent.injection 后台进程在所有用户中生效, zsh 放在所有用户都可见的 /usr/local/scripts 目录

#### 创建 /usr/local/scripts 目录并设置权限
```shell
sudo mkdir -m 755 -p /usr/local/scripts
```
#### 将 com.crack.agent.injection.launch.zsh 文件放到 /usr/local/scripts 目录后在设置权限和所有者
![img_2.png](images/img_2.png)  
```shell
sudo chown root:wheel /usr/local/scripts/com.crack.agent.injection.launch.zsh
sudo chmod 755 /usr/local/scripts/com.crack.agent.injection.launch.zsh
```

### 1.3 将 [com.crack.agent.injection.plist](agents/com.crack.agent.injection.plist) 文件放到 /Library/LaunchAgents 目录后在设置权限和所有者
![img_3.png](images/img_3.png)  
```shell
sudo chown root:wheel /Library/LaunchAgents/com.crack.agent.injection.plist
sudo chmod 644 /Library/LaunchAgents/com.crack.agent.injection.plist
```

### 1.4 检查 Macos 设置中登录项里面允许在后台运行
#### 这里必须要把 com.crack.agent.injection.launch.zsh 打开,否则在 com.crack.agent.injection 后台进程是不被允许运行 com.crack.agent.injection.launch.zsh
#### 纠结是否打开的顾虑: 这里的原理是利用 Macos 的 Agent 后台进程在用户登录成功后 launch 实例创建完成才加载的,只会执行一次 com.crack.agent.injection.launch.zsh 脚本后进入睡眠,所以 com.crack.agent.injection 后台进程不会在系统中运行,只用于在用户登录成功后运行一次
![img_4.png](images/img_4.png)  

### 1.5 清除所有的有关于设置 vmoptions 的环境变量 (可选)
#### 此时在用户根目录下的 shell 配置文件中的设置 vmoptions 环境都可有可无了,因为已经让用户登录成功后加载 com.crack.agent.injection 后台进程运行一次 com.crack.agent.injection.launch.zsh 设置好了
#### 对于 .zshenv, .zprofile, .zshrc 等等关于 shell 配置文件中的设置 vmoptions 都可以删除
![img_5.png](images/img_5.png)  

## 2.Macos 重启后 AlDente 需要安装 Helper
<img src="images/helper.png" alt="idea" height="200" />

### 2.1 将 [com.crack.daemon.mount.helper.zsh](daemons/com.crack.daemon.mount.helper.zsh) 文件放到 /Library/PrivilegedHelperTools 目录后在设置权限和所有者
![img_6.png](images/img_6.png)  
```shell
sudo chown root:wheel /Library/PrivilegedHelperTools/com.crack.daemon.mount.helper.zsh
sudo chmod 544 /Library/PrivilegedHelperTools/com.crack.daemon.mount.helper.zsh
```

### 2.2 将 [com.crack.daemon.mount.plist](daemons/com.crack.daemon.mount.plist) 文件放到 /Library/LaunchDaemons 目录后在设置权限和所有者
![img_7.png](images/img_7.png)  
```shell
sudo chown root:wheel /Library/LaunchDaemons/com.crack.daemon.mount.plist
sudo chmod 644 /Library/LaunchDaemons/com.crack.daemon.mount.plist
```

### 2.3 检查 Macos 设置中登录项里面允许在后台运行
#### 这里必须要把 com.crack.daemon.mount.helper.zsh 打开,否则在 com.crack.daemon.mount 后台进程是不被允许运行 com.crack.daemon.mount.helper.zsh
#### 纠结是否打开的顾虑: 这里的原理是利用 Macos 的 Daemon 后台进程在开机处于苹果logo的那段时间 system launch 实例创建完成才加载的,只会执行一次 com.crack.daemon.mount.helper.zsh 脚本后进入睡眠,所以 com.crack.daemon.mount 后台进程不会在系统中运行,只用于在开机处于苹果logo的那段时间运行一次
![img_8.png](images/img_8.png)
