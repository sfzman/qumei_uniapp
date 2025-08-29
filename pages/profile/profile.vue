<template>
	<view class="container">
		<!-- 用户信息区域 -->
		<view class="user-section">
			<view class="user-info">
				<view class="avatar-container" @tap="changeAvatar">
					<image :src="userInfo.avatar" mode="aspectFill" class="avatar"></image>
					<view class="avatar-edit">
						<text class="edit-icon">📷</text>
					</view>
				</view>
				<view class="user-details">
					<text class="username">{{ userInfo.nickname || '未设置昵称' }}</text>
					<text class="user-id">ID: {{ userInfo.id || '游客' }}</text>
				</view>
			</view>
			<view class="user-stats">
				<view class="stat-item">
					<text class="stat-number">{{ userInfo.processedCount || 0 }}</text>
					<text class="stat-label">已处理</text>
				</view>
				<view class="stat-divider"></view>
				<view class="stat-item">
					<text class="stat-number">{{ userInfo.savedCount || 0 }}</text>
					<text class="stat-label">已保存</text>
				</view>
			</view>
		</view>

		<!-- 功能菜单 -->
		<view class="menu-section">
			<view class="menu-group">
				<view class="menu-item" @tap="navigateTo('/pages/settings/settings')">
					<view class="menu-left">
						<text class="menu-icon">⚙️</text>
						<text class="menu-text">设置</text>
					</view>
					<text class="menu-arrow">→</text>
				</view>
				<view class="menu-item" @tap="navigateTo('/pages/help/help')">
					<view class="menu-left">
						<text class="menu-icon">❓</text>
						<text class="menu-text">帮助与反馈</text>
					</view>
					<text class="menu-arrow">→</text>
				</view>
				<view class="menu-item" @tap="navigateTo('/pages/about/about')">
					<view class="menu-left">
						<text class="menu-icon">ℹ️</text>
						<text class="menu-text">关于我们</text>
					</view>
					<text class="menu-arrow">→</text>
				</view>
			</view>

			<view class="menu-group">
				<view class="menu-item" @tap="shareApp">
					<view class="menu-left">
						<text class="menu-icon">📤</text>
						<text class="menu-text">分享应用</text>
					</view>
					<text class="menu-arrow">→</text>
				</view>
				<view class="menu-item" @tap="rateApp">
					<view class="menu-left">
						<text class="menu-icon">⭐</text>
						<text class="menu-text">给个好评</text>
					</view>
					<text class="menu-arrow">→</text>
				</view>
			</view>

			<view class="menu-group">
				<view class="menu-item" @tap="clearCache">
					<view class="menu-left">
						<text class="menu-icon">🗑️</text>
						<text class="menu-text">清理缓存</text>
					</view>
					<view class="menu-right">
						<text class="cache-size">{{ cacheSize }}</text>
						<text class="menu-arrow">→</text>
					</view>
				</view>
			</view>

			<!-- 登录/退出按钮 -->
			<view class="menu-group">
				<view v-if="!userInfo.isLogin" class="menu-item login-btn" @tap="login">
					<text class="login-text">登录/注册</text>
				</view>
				<view v-else class="menu-item logout-btn" @tap="logout">
					<text class="logout-text">退出登录</text>
				</view>
			</view>
		</view>

		<!-- 版本信息 -->
		<view class="version-info">
			<text class="version-text">版本号：{{ appVersion }}</text>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				userInfo: {
					id: '',
					nickname: '',
					avatar: 'https://via.placeholder.com/120x120/667EEA/FFFFFF?text=头像',
					isLogin: false,
					processedCount: 0,
					savedCount: 0
				},
				cacheSize: '2.3MB',
				appVersion: '1.0.0'
			}
		},
		onLoad() {
			this.loadUserInfo();
			this.getCacheSize();
			// 监听登录成功事件
			uni.$on('uni-id-pages-login-success', this.loginSuccess);
		},
		onShow() {
			// 页面显示时刷新用户信息
			this.loadUserInfo();
		},
		onUnload() {
			// 页面卸载时移除监听
			uni.$off('uni-id-pages-login-success', this.loginSuccess);
		},
		methods: {
			// 加载用户信息
			loadUserInfo() {
				// 检查本地存储的登录状态
				const token = uni.getStorageSync('uni_id_token');
				const userInfo = uni.getStorageSync('uni_id_token_expired') > Date.now() ? uni.getStorageSync('userInfo') : null;
				
				if (token && userInfo) {
					this.userInfo = {
						...userInfo,
						isLogin: true,
						processedCount: userInfo.processedCount || 0,
						savedCount: userInfo.savedCount || 0
					};
				} else {
					this.userInfo.isLogin = false;
					this.userInfo.nickname = '';
					this.userInfo.id = '';
					this.userInfo.avatar = 'https://via.placeholder.com/120x120/667EEA/FFFFFF?text=头像';
				}
				console.log('用户信息:', this.userInfo);
			},
			
			// 更换头像
			changeAvatar() {
				uni.showActionSheet({
					itemList: ['从相册选择', '拍照'],
					success: (res) => {
						if (res.tapIndex === 0) {
							this.chooseImageFromAlbum();
						} else if (res.tapIndex === 1) {
							this.takePhoto();
						}
					}
				});
			},
			
			// 从相册选择
			chooseImageFromAlbum() {
				uni.chooseImage({
					count: 1,
					sourceType: ['album'],
					success: (res) => {
						// TODO: 上传头像
						console.log('选择头像:', res.tempFilePaths[0]);
						uni.showToast({
							title: '头像上传功能待实现',
							icon: 'none'
						});
					}
				});
			},
			
			// 拍照
			takePhoto() {
				uni.chooseImage({
					count: 1,
					sourceType: ['camera'],
					success: (res) => {
						// TODO: 上传头像
						console.log('拍照头像:', res.tempFilePaths[0]);
						uni.showToast({
							title: '头像上传功能待实现',
							icon: 'none'
						});
					}
				});
			},
			
			// 页面导航
			navigateTo(url) {
				console.log('导航到:', url);
				uni.showToast({
					title: '页面功能待实现',
					icon: 'none'
				});
				// TODO: 实现页面跳转
				// uni.navigateTo({ url: url });
			},
			
			// 分享应用
			shareApp() {
				// #ifdef MP-WEIXIN
				uni.share({
					provider: 'weixin',
					scene: 'WXSceneSession',
					type: 0,
					title: '一键祛魅',
					summary: '智能美颜处理，一键搞定',
					imageUrl: '/static/logo.png'
				});
				// #endif
				
				// #ifndef MP-WEIXIN
				uni.showToast({
					title: '分享功能待实现',
					icon: 'none'
				});
				// #endif
			},
			
			// 评价应用
			rateApp() {
				uni.showToast({
					title: '评价功能待实现',
					icon: 'none'
				});
				// TODO: 跳转到应用商店评价页面
			},
			
			// 清理缓存
			clearCache() {
				uni.showModal({
					title: '清理缓存',
					content: `确定要清理 ${this.cacheSize} 的缓存数据吗？`,
					success: (res) => {
						if (res.confirm) {
							// TODO: 实现清理缓存逻辑
							this.cacheSize = '0KB';
							uni.showToast({
								title: '缓存清理完成',
								icon: 'success'
							});
						}
					}
				});
			},
			
			// 获取缓存大小
			getCacheSize() {
				// TODO: 计算实际缓存大小
				console.log('获取缓存大小');
			},
			
			// 登录
			login() {
				// 跳转到uni-id-pages提供的登录页面
				// 默认会使用config.js中loginTypes配置的第一个登录方式（微信登录）
				uni.navigateTo({
					url: '/uni_modules/uni-id-pages/pages/login/login-withoutpwd'
				});
			},
			
			// 登录成功回调
			loginSuccess(e) {
				console.log('登录成功', e);
				// 重新加载用户信息
				this.loadUserInfo();
				uni.showToast({
					title: '登录成功',
					icon: 'success'
				});
			},
			
			// 退出登录
			logout() {
				uni.showModal({
					title: '退出登录',
					content: '确定要退出登录吗？',
					success: (res) => {
						if (res.confirm) {
							// 调用uni-id-pages的退出登录方法
							const uniIdCo = uniCloud.importObject('uni-id-co');
							uniIdCo.logout().then(() => {
								// 清理本地存储的登录信息
								uni.removeStorageSync('uni_id_token');
								uni.removeStorageSync('userInfo');
								
								// 更新UI状态
								this.userInfo.isLogin = false;
								this.userInfo.nickname = '';
								this.userInfo.id = '';
								this.userInfo.avatar = 'https://via.placeholder.com/120x120/667EEA/FFFFFF?text=头像';
								this.userInfo.processedCount = 0;
								this.userInfo.savedCount = 0;
								
								uni.showToast({
									title: '已退出登录',
									icon: 'success'
								});
								
								// 触发全局退出登录事件
								uni.$emit('uni-id-pages-logout');
							}).catch((err) => {
								console.error('退出登录失败:', err);
								uni.showToast({
									title: '退出登录失败',
									icon: 'none'
								});
							});
						}
					}
				});
			}
		}
	}
</script>

<style scoped>
	.container {
		min-height: 100vh;
		background: #f5f5f5;
	}

	/* 用户信息区域 */
	.user-section {
		background: linear-gradient(135deg, #667EEA 0%, #764BA2 100%);
		padding: 60rpx 40rpx 40rpx;
		padding-top: calc(var(--status-bar-height) + 60rpx);
	}

	.user-info {
		display: flex;
		align-items: center;
		margin-bottom: 40rpx;
	}

	.avatar-container {
		position: relative;
		margin-right: 32rpx;
	}

	.avatar {
		width: 120rpx;
		height: 120rpx;
		border-radius: 60rpx;
		background: #FFFFFF;
		border: 4rpx solid rgba(255, 255, 255, 0.3);
	}

	.avatar-edit {
		position: absolute;
		bottom: 0;
		right: 0;
		width: 40rpx;
		height: 40rpx;
		background: #FFFFFF;
		border-radius: 20rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		box-shadow: 0 4rpx 12rpx rgba(0, 0, 0, 0.15);
	}

	.edit-icon {
		font-size: 20rpx;
	}

	.user-details {
		flex: 1;
	}

	.username {
		display: block;
		font-size: 40rpx;
		font-weight: bold;
		color: #FFFFFF;
		margin-bottom: 8rpx;
	}

	.user-id {
		display: block;
		font-size: 28rpx;
		color: rgba(255, 255, 255, 0.8);
	}

	.user-stats {
		display: flex;
		align-items: center;
		justify-content: center;
		background: rgba(255, 255, 255, 0.2);
		border-radius: 20rpx;
		padding: 24rpx;
		backdrop-filter: blur(10rpx);
	}

	.stat-item {
		flex: 1;
		display: flex;
		flex-direction: column;
		align-items: center;
	}

	.stat-number {
		font-size: 48rpx;
		font-weight: bold;
		color: #FFFFFF;
		margin-bottom: 8rpx;
	}

	.stat-label {
		font-size: 26rpx;
		color: rgba(255, 255, 255, 0.8);
	}

	.stat-divider {
		width: 2rpx;
		height: 60rpx;
		background: rgba(255, 255, 255, 0.3);
		margin: 0 40rpx;
	}

	/* 功能菜单 */
	.menu-section {
		padding: 20rpx;
	}

	.menu-group {
		background: #FFFFFF;
		border-radius: 16rpx;
		margin-bottom: 20rpx;
		overflow: hidden;
		box-shadow: 0 4rpx 12rpx rgba(0, 0, 0, 0.05);
	}

	.menu-item {
		display: flex;
		align-items: center;
		justify-content: space-between;
		padding: 32rpx 40rpx;
		border-bottom: 2rpx solid #F5F5F5;
		transition: all 0.3s ease;
	}

	.menu-item:last-child {
		border-bottom: none;
	}

	.menu-item:active {
		background: #F8F8F8;
	}

	.menu-left {
		display: flex;
		align-items: center;
		flex: 1;
	}

	.menu-icon {
		font-size: 40rpx;
		margin-right: 24rpx;
	}

	.menu-text {
		font-size: 32rpx;
		color: #333333;
	}

	.menu-right {
		display: flex;
		align-items: center;
	}

	.cache-size {
		font-size: 28rpx;
		color: #999999;
		margin-right: 16rpx;
	}

	.menu-arrow {
		font-size: 32rpx;
		color: #CCCCCC;
	}

	/* 登录/退出按钮 */
	.login-btn {
		justify-content: center;
		background: linear-gradient(135deg, #667EEA 0%, #764BA2 100%);
	}

	.login-text {
		font-size: 32rpx;
		font-weight: 500;
		color: #FFFFFF;
	}

	.logout-btn {
		justify-content: center;
	}

	.logout-text {
		font-size: 32rpx;
		color: #FF4D4F;
	}

	/* 版本信息 */
	.version-info {
		padding: 40rpx;
		text-align: center;
	}

	.version-text {
		font-size: 26rpx;
		color: #CCCCCC;
	}
</style>
