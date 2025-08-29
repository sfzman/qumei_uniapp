# uni-id-pages 登录功能配置指南

## 已完成的配置

✅ 配置 uni-id-pages 的微信 appid  
✅ 在 main.js 中初始化 uni-id-pages 模块  
✅ 修改 profile.vue 中的登录逻辑  
✅ 添加登录成功/退出登录的事件处理  
✅ 复制 uni-id-co 云函数到项目目录  

## 需要手动完成的步骤

### 1. 配置 uni-id-co 云函数密钥

请编辑 `uniCloud-aliyun/cloudfunctions/uni-id-co/config.json` 文件，替换以下占位符：

```json
{
  "passwordSecret": "请设置一个强密码加密密钥",
  "tokenSecret": "请设置一个强Token加密密钥", 
  "app": {
    "oauth": {
      "weixin": {
        "appid": "wx6ce094ab44856e16",
        "appsecret": "请填入你的微信应用密钥"
      }
    }
  }
}
```

### 2. 上传云函数

1. 在 HBuilderX 中打开项目
2. 右键点击 `uniCloud-aliyun/cloudfunctions/uni-id-co` 目录
3. 选择 "上传部署" 
4. 等待部署完成

### 3. 初始化数据库

1. 在 HBuilderX 中右键点击 `uniCloud-aliyun/database` 目录
2. 选择 "上传DB Schema及扩展校验函数"
3. 或者通过 uniCloud Web控制台手动创建必要的数据表

### 4. 配置隐私政策链接

编辑 `uni_modules/uni-id-pages/config.js`，将以下链接替换为你的实际链接：

```javascript
agreements: {
  serviceUrl: 'https://你的域名.com/service', // 用户服务协议链接
  privacyUrl: 'https://你的域名.com/privacy', // 隐私政策条款链接
}
```

### 5. 微信小程序配置（如果需要）

如果要在微信小程序中使用，请在 `manifest.json` 的 `mp-weixin` 节点中添加微信小程序的 appid：

```json
"mp-weixin": {
  "appid": "你的微信小程序appid",
  "setting": {
    "urlCheck": false
  },
  "usingComponents": true
}
```

## 登录功能说明

### 支持的登录方式

- 微信登录（App、H5、小程序）
- 用户名密码登录

### 登录页面路径

- 免密登录（微信登录等）: `/uni_modules/uni-id-pages/pages/login/login-withoutpwd`
- 密码登录: `/uni_modules/uni-id-pages/pages/login/login-withpwd`

### 用法示例

```javascript
// 跳转到登录页面（默认微信登录）
uni.navigateTo({
  url: '/uni_modules/uni-id-pages/pages/login/login-withoutpwd'
});

// 指定特定登录方式
uni.navigateTo({
  url: '/uni_modules/uni-id-pages/pages/login/login-withoutpwd?type=username'
});
```

### 监听登录事件

```javascript
// 监听登录成功
uni.$on('uni-id-pages-login-success', (userInfo) => {
  console.log('用户登录成功', userInfo);
});

// 监听退出登录
uni.$on('uni-id-pages-logout', () => {
  console.log('用户已退出登录');
});
```

## 测试步骤

1. 运行项目到手机或模拟器
2. 进入个人中心页面
3. 点击"登录/注册"按钮
4. 选择微信登录或用户名登录
5. 完成登录流程
6. 验证登录状态和用户信息显示

## 注意事项

- 微信登录需要在真机或自定义调试基座上测试
- 确保 uniCloud 服务空间已创建并关联
- 云函数配置的密钥要足够复杂且保密
- 生产环境请使用正式的隐私政策链接
