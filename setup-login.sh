#!/bin/bash

echo "🚀 uni-id-pages 登录功能配置脚本"
echo "=================================="

# 提示用户输入必要的配置信息
echo
echo "请提供以下配置信息："

# 微信应用密钥
read -p "请输入微信应用密钥 (appsecret): " WECHAT_SECRET

# 密码加密密钥
read -p "请输入密码加密密钥 (建议32位随机字符): " PASSWORD_SECRET

# Token加密密钥  
read -p "请输入Token加密密钥 (建议32位随机字符): " TOKEN_SECRET

# 更新配置文件
echo
echo "📝 更新配置文件..."

CONFIG_FILE="uniCloud-aliyun/cloudfunctions/uni-id-co/config.json"

# 使用 sed 替换配置
sed -i '' "s/your-wechat-appsecret-here/$WECHAT_SECRET/g" "$CONFIG_FILE"
sed -i '' "s/your-password-secret-key-here/$PASSWORD_SECRET/g" "$CONFIG_FILE"
sed -i '' "s/your-token-secret-key-here/$TOKEN_SECRET/g" "$CONFIG_FILE"

echo "✅ 配置文件已更新！"

echo
echo "📋 下一步操作："
echo "1. 在 HBuilderX 中打开项目"
echo "2. 右键 uniCloud-aliyun/cloudfunctions/uni-id-co 选择 '上传部署'"
echo "3. 右键 uniCloud-aliyun/database 选择 '上传DB Schema及扩展校验函数'"
echo "4. 运行项目测试登录功能"

echo
echo "📖 详细配置说明请查看: deploy-setup.md"
echo "🎉 配置完成！"
