# Git 入门：零基础到日常够用

> 面向完全没用过 Git 的人。看完照着做三遍，基本就会了。
> 代码目录：`D:\VSCodeProjects`

---

## 一、先搞懂 4 个地方

Git 把代码分四个层次，理解了这四个词，命令就不用死记：

```
工作区        暂存区        本地仓库        远程仓库
(你写代码) → (待提交清单) → (本机历史记录) → (GitHub 云端)
  写文件         git add        git commit       git push
```

用拍照打比方：

- **工作区** = 你眼前这堆代码，随时改，Git 不管
- **暂存区** = 你挑出来"准备进这张照片"的东西
- **本地仓库** = 拍下来的照片，存在自己电脑里，可以回看任何一张
- **远程仓库** = 把照片传上 GitHub，换台电脑也能拿走

**关键点：`git add` 和 `git commit` 是两步，不是一步。** 这是新手最容易困惑的地方，
分开是为了让你能"只提交这次想提交的部分"，而不是把乱七八糟的改动全打包。

---

## 二、每天只要 4 条命令

进入代码目录（VS Code 终端已在这个目录时跳过）：

```bash
cd D:\VSCodeProjects
```

### 1. 看现在什么状态

```bash
git status
```

红字 = 改了但还没准备提交；绿字 = 已进入暂存区。
**这条命令随便敲，没有任何副作用**，是你最常用的。

### 2. 把改动放进暂存区

```bash
git add -A
```

`-A` 表示所有改动（新增、修改、删除）。

只想提交某一个文件时：

```bash
git add cpp/hello.cpp
```

### 3. 拍下一张照片（提交）

```bash
git commit -m "完成练习：用循环打印九九乘法表"
```

`-m` 后面是说明，写清楚"这次干了什么"。以后回看历史全靠它。

**说明要写人话**，别写 "update"、"123" —— 三个月后你自己都看不懂。

### 4. 传到 GitHub

```bash
git push
```

传完刷新 `https://github.com/xiaopi1111/C-` 就能看到。

---

## 三、四条保命命令

### 我改了啥？记不清了

```bash
git diff
```

逐行显示你改了什么（`+` 是加的，`-` 是删的）。

### 我提交过什么？

```bash
git log --oneline
```

一行一个提交，`c5fa727` 这种是提交编号（哈希），后面能用来回退。

### 这个文件我改坏了，想变回上次提交的样子

```bash
git restore cpp/hello.cpp
```

**注意：改坏的内容会丢，不能撤销。** 确定不要了再用。

### 刚提交完发现说明写错了

```bash
git commit --amend -m "改正后的说明"
```

---

## 四、在 VS Code 里点鼠标也行（推荐新手用这个）

1. 左侧活动栏点 **源代码管理** 图标（像分叉树枝那个）
2. 改过的文件会在「更改」里列出来
3. 鼠标悬停文件，点 **+** 号 → 相当于 `git add`
4. 上方输入框写一句说明 → 点 **✓ 提交** → 相当于 `git commit`
5. 点 **同步更改** 或状态栏的循环箭头 → 相当于 `git push`

图形界面不用记命令，但**原理和上面四条一一对应**，看懂对应关系就够了。

---

## 五、新手必踩的 5 个坑

### 1. 忘了先拉取，直接推，被拒绝

报错类似：`Updates were rejected because the remote contains work that you do not have`

意思：GitHub 上有你本机没有的新内容。解决：

```bash
git pull
git push
```

`pull` = 把云端的新东西拿下来合并。

### 2. 出现冲突（conflict）

两个地方改了同一行，Git 不知道该留哪个。文件里会出现：

```
<<<<<<< HEAD
你的版本
=======
云端的版本
>>>>>>> origin/main
```

手动改成你想要的样子，**把 `<<<<<<<`、`=======`、`>>>>>>>` 这三行本身删掉**，然后：

```bash
git add -A
git commit -m "解决冲突"
```

### 3. 把不该传的东西传上去了（比如 .exe）

编译产物不该进仓库。`.gitignore` 就是干这个的：

```
*.exe
__pycache__/
.venv/
```

**规则只对还没提交过的文件生效**。已经提交过的要额外清掉：

```bash
git rm --cached hello.exe
git commit -m "移除编译产物"
```

### 4. 不小心 `git add` 了一堆不想要的文件

```bash
git restore --staged .
```

只清空暂存区，文件本身不动。

### 5. 想看某个提交具体改了啥

```bash
git show c5fa727
```

---

## 六、给你的三条练习建议

**练习 1（感受流程）**：随便改一行 `hello.cpp` 里的输出文字 → `git status` 看它变红 → `git add -A` → `git status` 看变绿 → `git commit -m "改输出"` → `git push`。走一遍就有感觉了。

**练习 2（感受回退）**：改坏一个文件 → `git restore 文件名` → 看它恢复成上次提交的样子。你会立刻明白"提交"的价值。

**练习 3（感受历史）**：`git log --oneline` 看你的提交列表，用 `git show` 看某一次改了什么。

---

## 七、常用命令速查表

| 想干的事 | 命令 |
|---|---|
| 看状态 | `git status` |
| 看改了什么 | `git diff` |
| 全部加入暂存区 | `git add -A` |
| 提交 | `git commit -m "说明"` |
| 推送 | `git push` |
| 拉取云端更新 | `git pull` |
| 看历史 | `git log --oneline` |
| 看某次提交详情 | `git show 哈希` |
| 撤销未提交的修改 | `git restore 文件名` |
| 清空暂存区 | `git restore --staged .` |
| 改正上次提交说明 | `git commit --amend -m "新说明"` |
| 看远端地址 | `git remote -v` |

---

## 八、你现在这套环境的现成信息

```
本地代码目录：D:\VSCodeProjects
远程仓库：    https://github.com/xiaopi1111/C-
分支：        main（已设置跟踪 origin/main）
Git 位置：    D:\Git
SSH 密钥：    C:\Users\35050\.ssh\id_ed25519（已配好，推送免密）
身份：        xiaopi1111 <350506468@qq.com>
```

所以在这个目录里，**你不需要再配任何东西，改完代码直接 `git add` / `commit` / `push` 就行**。
